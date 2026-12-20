package com.akhoa1410.wp81launcher.ui;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.pm.PackageManager;
import android.graphics.Bitmap;
import android.graphics.Camera;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextWatcher;
import android.util.LruCache;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.view.inputmethod.InputMethodManager;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;

import com.akhoa1410.wp81launcher.R;
import com.akhoa1410.wp81launcher.data.MetroIconPack;
import com.akhoa1410.wp81launcher.data.ThemeManager;
import com.akhoa1410.wp81launcher.model.AppInfo;
import com.akhoa1410.wp81launcher.util.SystemActions;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * 99% faithful Windows Phone 8.1 App List (API 18 pure Java SDK):
 *  - Pure flat #FF000000 background
 *  - Always-visible WP 8.1 flat 0dp-corner search bar with white/gray border & crisp white magnifying glass
 *  - Instant Vietnamese diacritic-insensitive filtering (AppInfo.normalizeForSearch)
 *  - 44dp x 44dp Accent-bordered section letter squares (#, a, b, c...)
 *  - 3D Camera Jump List overlay (4 columns x 7 rows): active letters in Accent, empty letters in #333333
 *  - Flat WP 8.1 long-press context menu (no Holo dialog): Pin to Start, Uninstall, App Info
 *  - Respects Settings.System["nokia_disable_fastlane"] (never renders redundant Recents/Fastlane tab)
 */
public final class AppListView extends FrameLayout {
    public interface Listener {
        void onBackToStart();
        void onLaunchApp(AppInfo app);
        void onPinAppToStart(AppInfo app);
    }

    private static final String[] ALPHABET_28 = new String[]{
            "#", "a", "b", "c",
            "d", "e", "f", "g",
            "h", "i", "j", "k",
            "l", "m", "n", "o",
            "p", "q", "r", "s",
            "t", "u", "v", "w",
            "x", "y", "z", ""
    };
    private static final int JUMP_COLS = 4;
    private static final int JUMP_ROWS = 7;

    private static final class RowItem {
        final boolean isHeader;
        final String header;
        final AppInfo app;

        RowItem(String header) {
            this.isHeader = true;
            this.header = header;
            this.app = null;
        }

        RowItem(AppInfo app) {
            this.isHeader = false;
            this.header = null;
            this.app = app;
        }
    }

    private final ThemeManager mTheme;
    private final float mDensity;
    private Listener mListener;

    private final List<AppInfo> mAllApps = new ArrayList<AppInfo>();
    private final List<RowItem> mRows = new ArrayList<RowItem>();
    private final Map<String, Integer> mSectionPositions = new HashMap<String, Integer>();

    private final LruCache<String, Bitmap> mIconCache = MetroIconPack.getSharedCache();
    private final MetroIconPack mIconPack;
    private final Handler mMainHandler = new Handler(Looper.getMainLooper());
    private final ExecutorService mIconExecutor = Executors.newFixedThreadPool(2);

    private final LinearLayout mSearchBoxFrame;
    private final GradientDrawable mSearchBorder;
    private final EditText mSearchBox;
    private final SearchGlyphView mSearchGlyph;
    private final ListView mListView;
    private final AppListAdapter mAdapter;
    private final TextView mEmptyView;

    // 3D Jump List (4 cols x 7 rows)
    private final JumpList3DContainer mJumpOverlay;
    private final TextView[] mJumpCells = new TextView[ALPHABET_28.length];
    private ValueAnimator mJumpAnimator;
    private boolean mJumpOpen = false;

    // Flat WP 8.1 long-press context menu
    private final FrameLayout mContextScrim;
    private final LinearLayout mContextPanel;
    private final TextView mContextTitle;
    private AppInfo mContextTargetApp;
    private boolean mContextOpen = false;

    public AppListView(Context context, ThemeManager theme) {
        super(context);
        mTheme = theme;
        mIconPack = new MetroIconPack(context);
        mIconPack.preloadAllBuiltInIcons();
        mDensity = context.getResources().getDisplayMetrics().density;
        setBackgroundColor(0xFF000000);

        LinearLayout column = new LinearLayout(context);
        column.setOrientation(LinearLayout.VERTICAL);
        column.setBackgroundColor(0xFF000000);
        addView(column, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));

        // 1) WP 8.1 Flat Search Bar (0dp corners, white/gray border, crisp white magnifying glass on right)
        LinearLayout topBar = new LinearLayout(context);
        topBar.setOrientation(LinearLayout.HORIZONTAL);
        topBar.setGravity(Gravity.CENTER_VERTICAL);
        topBar.setPadding(dp(12), dp(22), dp(12), dp(10));
        topBar.setBackgroundColor(0xFF000000);

        mSearchBoxFrame = new LinearLayout(context);
        mSearchBoxFrame.setOrientation(LinearLayout.HORIZONTAL);
        mSearchBoxFrame.setGravity(Gravity.CENTER_VERTICAL);
        mSearchBorder = new GradientDrawable();
        mSearchBorder.setShape(GradientDrawable.RECTANGLE);
        mSearchBorder.setCornerRadius(0f);
        mSearchBorder.setColor(0xFF0A0A0A);
        mSearchBorder.setStroke(Math.max(1, dp(1.5f)), 0xFF888888);
        mSearchBoxFrame.setBackground(mSearchBorder);

        mSearchBox = new EditText(context);
        mSearchBox.setSingleLine(true);
        mSearchBox.setHint(R.string.search_hint);
        mSearchBox.setHintTextColor(0xFF7A7A7A);
        mSearchBox.setTextColor(0xFFFFFFFF);
        mSearchBox.setTextSize(17f);
        mSearchBox.setTypeface(mTheme.getFontRegular());
        mSearchBox.setBackgroundColor(Color.TRANSPARENT);
        mSearchBox.setPadding(dp(12), dp(0), dp(4), dp(0));
        mSearchBox.setGravity(Gravity.CENTER_VERTICAL);
        mSearchBox.setOnFocusChangeListener(new OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                mSearchBorder.setStroke(Math.max(1, dp(1.5f)), hasFocus ? 0xFFFFFFFF : 0xFF888888);
                mSearchBoxFrame.invalidate();
            }
        });
        mSearchBox.addTextChangedListener(new TextWatcher() {
            @Override
            public void beforeTextChanged(CharSequence s, int start, int count, int after) {
            }

            @Override
            public void onTextChanged(CharSequence s, int start, int before, int count) {
                String q = s != null ? s.toString() : "";
                mSearchGlyph.setClearMode(q.length() > 0);
                rebuildRows(q);
            }

            @Override
            public void afterTextChanged(Editable s) {
            }
        });
        mSearchBoxFrame.addView(mSearchBox, new LinearLayout.LayoutParams(0, dp(42), 1f));

        mSearchGlyph = new SearchGlyphView(context);
        mSearchGlyph.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                if (mSearchBox.getText() != null && mSearchBox.getText().length() > 0) {
                    mSearchBox.setText("");
                    mSearchBox.clearFocus();
                    hideKeyboard();
                } else {
                    mSearchBox.requestFocus();
                }
            }
        });
        mSearchBoxFrame.addView(mSearchGlyph, new LinearLayout.LayoutParams(dp(42), dp(42)));
        topBar.addView(mSearchBoxFrame, new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, dp(42)));
        column.addView(topBar, new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));

        // 2) Alphabetical App ListView (pure black, flat, zero gray selector/overscroll/dividers)
        mListView = new ListView(context);
        mListView.setBackgroundColor(0xFF000000);
        mListView.setDivider(null);
        mListView.setDividerHeight(0);
        mListView.setCacheColorHint(Color.BLACK);
        mListView.setScrollingCacheEnabled(false);
        mListView.setDrawSelectorOnTop(false);
        mListView.setSelector(new ColorDrawable(Color.TRANSPARENT));
        mListView.setOverScrollMode(View.OVER_SCROLL_NEVER);
        mListView.setVerticalScrollBarEnabled(false);
        mListView.setFastScrollEnabled(false);
        mAdapter = new AppListAdapter();
        mListView.setAdapter(mAdapter);

        mListView.setOnItemClickListener(new AdapterView.OnItemClickListener() {
            @Override
            public void onItemClick(AdapterView<?> parent, View view, int position, long id) {
                if (position < 0 || position >= mRows.size()) {
                    return;
                }
                RowItem row = mRows.get(position);
                if (row.isHeader) {
                    hideKeyboard();
                    openJumpList3D();
                } else if (mListener != null) {
                    hideKeyboard();
                    mListener.onLaunchApp(row.app);
                }
            }
        });

        mListView.setOnItemLongClickListener(new AdapterView.OnItemLongClickListener() {
            @Override
            public boolean onItemLongClick(AdapterView<?> parent, View view, int position, long id) {
                if (position < 0 || position >= mRows.size()) {
                    return false;
                }
                RowItem row = mRows.get(position);
                if (row.isHeader || row.app == null) {
                    return false;
                }
                hideKeyboard();
                showFlatContextMenu(row.app);
                return true;
            }
        });

        column.addView(mListView, new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, 0, 1f));

        // Empty filter notice
        mEmptyView = new TextView(context);
        mEmptyView.setText(R.string.no_apps_found);
        mEmptyView.setTextColor(0xFF888888);
        mEmptyView.setTextSize(16f);
        mEmptyView.setTypeface(mTheme.getFontRegular());
        mEmptyView.setGravity(Gravity.CENTER);
        mEmptyView.setVisibility(GONE);
        addView(mEmptyView, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));

        // 3) Full-screen 3D Jump List overlay (4 columns x 7 rows = 28 slots)
        mJumpOverlay = new JumpList3DContainer(context);
        mJumpOverlay.setBackgroundColor(0xFF000000);
        mJumpOverlay.setVisibility(GONE);
        mJumpOverlay.setClickable(true);
        buildJumpListGrid(context);
        addView(mJumpOverlay, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));

        // 4) Flat WP 8.1 long-press context menu (no Holo AlertDialog!)
        mContextScrim = new FrameLayout(context);
        mContextScrim.setBackgroundColor(0xC8000000);
        mContextScrim.setVisibility(GONE);
        mContextScrim.setClickable(true);
        mContextScrim.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                hideContextMenu();
            }
        });

        mContextPanel = new LinearLayout(context);
        mContextPanel.setOrientation(LinearLayout.VERTICAL);
        mContextPanel.setBackgroundColor(0xFF171717);
        mContextPanel.setClickable(true);
        LayoutParams panelLp = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT, Gravity.CENTER);
        panelLp.setMargins(dp(22), 0, dp(22), 0);

        mContextTitle = new TextView(context);
        mContextTitle.setTextColor(0xFFFFFFFF);
        mContextTitle.setTextSize(20f);
        mContextTitle.setTypeface(mTheme.getFontLight());
        mContextTitle.setSingleLine(true);
        mContextTitle.setPadding(dp(18), dp(16), dp(18), dp(12));
        mContextPanel.addView(mContextTitle);

        addContextDivider(context, mContextPanel);
        addContextItem(context, mContextPanel, R.string.action_pin_to_start, new OnClickListener() {
            @Override
            public void onClick(View v) {
                AppInfo target = mContextTargetApp;
                hideContextMenu();
                if (target != null && mListener != null) {
                    mListener.onPinAppToStart(target);
                }
            }
        });
        addContextDivider(context, mContextPanel);
        addContextItem(context, mContextPanel, R.string.action_uninstall, new OnClickListener() {
            @Override
            public void onClick(View v) {
                AppInfo target = mContextTargetApp;
                hideContextMenu();
                if (target != null) {
                    SystemActions.uninstallApp(getContext(), target.packageName);
                }
            }
        });
        addContextDivider(context, mContextPanel);
        addContextItem(context, mContextPanel, R.string.action_app_info, new OnClickListener() {
            @Override
            public void onClick(View v) {
                AppInfo target = mContextTargetApp;
                hideContextMenu();
                if (target != null) {
                    SystemActions.openAppInfo(getContext(), target.packageName);
                }
            }
        });

        mContextScrim.addView(mContextPanel, panelLp);
        addView(mContextScrim, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
    }

    private void addContextDivider(Context context, LinearLayout parent) {
        View div = new View(context);
        div.setBackgroundColor(0xFF2A2A2A);
        parent.addView(div, new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, Math.max(1, dp(1))));
    }

    private void addContextItem(Context context, LinearLayout parent, int stringRes, OnClickListener listener) {
        TextView tv = new TextView(context);
        tv.setText(stringRes);
        tv.setTextColor(0xFFFFFFFF);
        tv.setTextSize(17f);
        tv.setTypeface(mTheme.getFontRegular());
        tv.setPadding(dp(18), dp(14), dp(18), dp(14));
        tv.setClickable(true);
        tv.setBackground(createFlatPressDrawable(0xFF282828));
        tv.setOnClickListener(listener);
        parent.addView(tv, new LinearLayout.LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
    }

    private StateListDrawable createFlatPressDrawable(int pressedColor) {
        StateListDrawable sld = new StateListDrawable();
        sld.addState(new int[]{android.R.attr.state_pressed}, new ColorDrawable(pressedColor));
        sld.addState(new int[]{}, new ColorDrawable(0x00000000));
        return sld;
    }

    private void buildJumpListGrid(Context context) {
        LinearLayout gridRows = new LinearLayout(context);
        gridRows.setOrientation(LinearLayout.VERTICAL);
        gridRows.setGravity(Gravity.CENTER);
        gridRows.setPadding(dp(18), dp(28), dp(18), dp(28));
        gridRows.setBackgroundColor(0xFF000000);

        int gap = dp(6);
        int idx = 0;
        for (int r = 0; r < JUMP_ROWS; r++) {
            LinearLayout row = new LinearLayout(context);
            row.setOrientation(LinearLayout.HORIZONTAL);
            LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                    LayoutParams.MATCH_PARENT, 0, 1f);
            if (r > 0) {
                rowLp.topMargin = gap;
            }
            for (int c = 0; c < JUMP_COLS; c++) {
                final String letter = ALPHABET_28[idx];
                TextView cell = new TextView(context);
                cell.setGravity(Gravity.START | Gravity.BOTTOM);
                cell.setPadding(dp(10), dp(4), dp(4), dp(8));
                cell.setTextSize(26f);
                cell.setTypeface(mTheme.getFontLight());
                cell.setText(letter);
                LinearLayout.LayoutParams cellLp = new LinearLayout.LayoutParams(
                        0, LayoutParams.MATCH_PARENT, 1f);
                if (c > 0) {
                    cellLp.leftMargin = gap;
                }
                if (letter.length() > 0) {
                    cell.setOnClickListener(new OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            Integer pos = mSectionPositions.get(letter);
                            if (pos != null) {
                                mListView.setSelectionFromTop(pos.intValue(), 0);
                                closeJumpList3D();
                            }
                        }
                    });
                } else {
                    cell.setVisibility(INVISIBLE);
                }
                mJumpCells[idx] = cell;
                row.addView(cell, cellLp);
                idx++;
            }
            gridRows.addView(row, rowLp);
        }
        mJumpOverlay.addView(gridRows, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
    }

    private void refreshJumpListColors() {
        int accent = mTheme.getAccentColor();
        for (int i = 0; i < ALPHABET_28.length; i++) {
            String letter = ALPHABET_28[i];
            TextView cell = mJumpCells[i];
            if (cell == null || letter.length() == 0) {
                continue;
            }
            boolean hasApps = mSectionPositions.containsKey(letter);
            if (hasApps) {
                cell.setBackgroundColor(accent);
                cell.setTextColor(0xFFFFFFFF);
                cell.setClickable(true);
            } else {
                cell.setBackgroundColor(0xFF333333);
                cell.setTextColor(0xFF707070);
                cell.setClickable(false);
            }
        }
    }

    private void openJumpList3D() {
        refreshJumpListColors();
        if (mJumpAnimator != null) {
            mJumpAnimator.cancel();
        }
        mJumpOpen = true;
        mJumpOverlay.setVisibility(VISIBLE);
        mJumpOverlay.setCameraProgress(0f);

        mJumpAnimator = ValueAnimator.ofFloat(0f, 1f);
        mJumpAnimator.setDuration(260);
        mJumpAnimator.setInterpolator(new DecelerateInterpolator(2.2f));
        mJumpAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator animation) {
                mJumpOverlay.setCameraProgress(((Float) animation.getAnimatedValue()).floatValue());
            }
        });
        mJumpAnimator.start();
    }

    private void closeJumpList3D() {
        if (!mJumpOpen) {
            return;
        }
        if (mJumpAnimator != null) {
            mJumpAnimator.cancel();
        }
        mJumpOpen = false;
        mJumpAnimator = ValueAnimator.ofFloat(1f, 0f);
        mJumpAnimator.setDuration(190);
        mJumpAnimator.setInterpolator(new AccelerateInterpolator(1.6f));
        mJumpAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator animation) {
                mJumpOverlay.setCameraProgress(((Float) animation.getAnimatedValue()).floatValue());
            }
        });
        mJumpAnimator.addListener(new AnimatorListenerAdapter() {
            @Override
            public void onAnimationEnd(Animator animation) {
                if (!mJumpOpen) {
                    mJumpOverlay.setVisibility(GONE);
                }
            }
        });
        mJumpAnimator.start();
    }

    private void showFlatContextMenu(AppInfo app) {
        mContextTargetApp = app;
        mContextTitle.setText(app.label);
        mContextTitle.setTextColor(mTheme.getAccentColor());
        mContextOpen = true;
        mContextScrim.setVisibility(VISIBLE);
        mContextScrim.setAlpha(0f);
        mContextPanel.setScaleX(0.95f);
        mContextPanel.setScaleY(0.95f);
        mContextScrim.animate().alpha(1f).setDuration(140).start();
        mContextPanel.animate().scaleX(1f).scaleY(1f).setDuration(160)
                .setInterpolator(new DecelerateInterpolator(2.0f)).start();
    }

    private void hideContextMenu() {
        mContextOpen = false;
        mContextTargetApp = null;
        mContextScrim.setVisibility(GONE);
    }

    private void hideKeyboard() {
        try {
            InputMethodManager imm = (InputMethodManager) getContext().getSystemService(Context.INPUT_METHOD_SERVICE);
            if (imm != null) {
                imm.hideSoftInputFromWindow(mSearchBox.getWindowToken(), 0);
            }
        } catch (Throwable ignored) {
        }
    }

    private int dp(float val) {
        return Math.round(val * mDensity);
    }

    public void setListener(Listener listener) {
        mListener = listener;
    }

    public void setApps(List<AppInfo> apps) {
        mAllApps.clear();
        if (apps != null) {
            mAllApps.addAll(apps);
        }
        rebuildRows(mSearchBox.getText() != null ? mSearchBox.getText().toString() : "");
        refreshJumpListColors();
    }

    public void setAccentColor(int accentColor) {
        mContextTitle.setTextColor(accentColor);
        refreshJumpListColors();
        mAdapter.notifyDataSetChanged();
    }

    public boolean isOverlayOpen() {
        return mJumpOpen || mContextOpen;
    }

    public boolean handleBackPressed() {
        if (mContextOpen) {
            hideContextMenu();
            return true;
        }
        if (mJumpOpen) {
            closeJumpList3D();
            return true;
        }
        if (mSearchBox.getText() != null && mSearchBox.getText().length() > 0) {
            mSearchBox.setText("");
            mSearchBox.clearFocus();
            hideKeyboard();
            return true;
        }
        return false;
    }

    private void rebuildRows(String queryRaw) {
        mRows.clear();
        mSectionPositions.clear();
        String normQuery = AppInfo.normalizeForSearch(queryRaw);
        String lastSection = null;

        for (int i = 0; i < mAllApps.size(); i++) {
            AppInfo app = mAllApps.get(i);
            if (normQuery.length() > 0 && !app.searchKey.contains(normQuery)) {
                continue;
            }
            if (normQuery.length() == 0 && !app.sectionKey.equals(lastSection)) {
                lastSection = app.sectionKey;
                mSectionPositions.put(lastSection, mRows.size());
                mRows.add(new RowItem(lastSection));
            }
            mRows.add(new RowItem(app));
        }

        mEmptyView.setVisibility(mRows.size() == 0 && mAllApps.size() > 0 ? VISIBLE : GONE);
        mAdapter.notifyDataSetChanged();
    }

    private static final class RowViewHolder {
        ImageView iconView;
        TextView labelView;
    }

    private static final class HeaderViewHolder {
        TextView letterView;
        GradientDrawable border;
    }

    private final class AppListAdapter extends BaseAdapter {
        @Override
        public int getCount() {
            return mRows.size();
        }

        @Override
        public Object getItem(int position) {
            return mRows.get(position);
        }

        @Override
        public long getItemId(int position) {
            return position;
        }

        @Override
        public int getItemViewType(int position) {
            return mRows.get(position).isHeader ? 0 : 1;
        }

        @Override
        public int getViewTypeCount() {
            return 2;
        }

        @Override
        public View getView(int position, View convertView, ViewGroup parent) {
            RowItem item = mRows.get(position);
            int accent = mTheme.getAccentColor();

            if (item.isHeader) {
                LinearLayout wrap;
                HeaderViewHolder hHolder;
                if (convertView == null) {
                    wrap = new LinearLayout(getContext());
                    wrap.setPadding(dp(12), dp(14), dp(12), dp(6));
                    wrap.setBackgroundColor(Color.TRANSPARENT);

                    TextView tv = new TextView(getContext());
                    tv.setGravity(Gravity.START | Gravity.BOTTOM);
                    tv.setPadding(dp(6), 0, 0, dp(4));
                    tv.setTextSize(22f);
                    tv.setTypeface(mTheme.getFontLight());

                    GradientDrawable border = new GradientDrawable();
                    border.setShape(GradientDrawable.RECTANGLE);
                    border.setCornerRadius(0f);
                    border.setColor(0xFF000000);
                    tv.setBackground(border);

                    wrap.addView(tv, new LinearLayout.LayoutParams(dp(44), dp(44)));
                    hHolder = new HeaderViewHolder();
                    hHolder.letterView = tv;
                    hHolder.border = border;
                    wrap.setTag(hHolder);
                } else {
                    wrap = (LinearLayout) convertView;
                    hHolder = (HeaderViewHolder) wrap.getTag();
                }
                wrap.setBackgroundColor(Color.TRANSPARENT);
                hHolder.border.setStroke(Math.max(1, dp(1.5f)), accent);
                hHolder.letterView.setTextColor(accent);
                hHolder.letterView.setText(item.header);
                return wrap;
            } else {
                final AppInfo app = item.app;
                LinearLayout row;
                final RowViewHolder holder;
                if (convertView == null) {
                    row = new LinearLayout(getContext());
                    row.setOrientation(LinearLayout.HORIZONTAL);
                    row.setGravity(Gravity.CENTER_VERTICAL);
                    row.setPadding(dp(12), dp(5), dp(12), dp(5));
                    row.setBackgroundColor(Color.TRANSPARENT);

                    ImageView icon = new ImageView(getContext());
                    icon.setScaleType(ImageView.ScaleType.FIT_CENTER);
                    LinearLayout.LayoutParams iconLp = new LinearLayout.LayoutParams(dp(44), dp(44));
                    icon.setPadding(dp(6), dp(6), dp(6), dp(6));
                    row.addView(icon, iconLp);

                    TextView label = new TextView(getContext());
                    label.setSingleLine(true);
                    label.setTextColor(0xFFFFFFFF);
                    label.setTextSize(19f);
                    label.setTypeface(mTheme.getFontRegular());
                    LinearLayout.LayoutParams lblLp = new LinearLayout.LayoutParams(0, LayoutParams.WRAP_CONTENT, 1f);
                    lblLp.setMargins(dp(12), 0, 0, 0);
                    row.addView(label, lblLp);

                    holder = new RowViewHolder();
                    holder.iconView = icon;
                    holder.labelView = label;
                    row.setTag(holder);
                } else {
                    row = (LinearLayout) convertView;
                    holder = (RowViewHolder) row.getTag();
                }

                row.setBackgroundColor(Color.TRANSPARENT);
                holder.iconView.setBackgroundColor(accent);
                holder.labelView.setText(app.label);

                // Mandatory anti-flicker tag check for both normal list & search filter modes
                final String tagKey = app.packageName;
                final String compKey = app.getComponentKey();
                holder.iconView.setTag(tagKey);

                Bitmap cached = mIconCache.get(compKey);
                if (cached == null || cached.isRecycled()) {
                    cached = mIconCache.get(tagKey);
                }
                if (cached == null || cached.isRecycled()) {
                    if (app.icon instanceof BitmapDrawable) {
                        Bitmap dBmp = ((BitmapDrawable) app.icon).getBitmap();
                        if (dBmp != null && !dBmp.isRecycled()) {
                            cached = dBmp;
                            mIconCache.put(compKey, dBmp);
                            mIconCache.put(tagKey, dBmp);
                        }
                    }
                }

                if (cached != null && !cached.isRecycled()) {
                    holder.iconView.setImageBitmap(cached);
                } else {
                    // NEVER leave stale recycled icon visible while loading from PackageManager
                    holder.iconView.setImageDrawable(null);
                    mIconExecutor.execute(new Runnable() {
                        @Override
                        public void run() {
                            Drawable raw = app.icon;
                            if (raw == null) {
                                try {
                                    PackageManager pm = getContext().getPackageManager();
                                    raw = pm.getApplicationIcon(tagKey);
                                } catch (Throwable ignored) {
                                }
                            }
                            final Bitmap loaded = mIconPack.resolveBitmap(app.packageName, app.className, app.label, raw);
                            if (loaded != null && !loaded.isRecycled()) {
                                mIconCache.put(compKey, loaded);
                                mIconCache.put(tagKey, loaded);
                                mMainHandler.post(new Runnable() {
                                    @Override
                                    public void run() {
                                        if (tagKey.equals(holder.iconView.getTag())) {
                                            holder.iconView.setImageBitmap(loaded);
                                        }
                                    }
                                });
                            }
                        }
                    });
                }
                return row;
            }
        }
    }

    /**
     * Crisp white magnifying glass / clear (×) icon rendered directly inside the WP 8.1 search box.
     */
    private final class SearchGlyphView extends View {
        private final Paint mPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private boolean mClearMode = false;

        SearchGlyphView(Context context) {
            super(context);
            mPaint.setStyle(Paint.Style.STROKE);
            mPaint.setColor(0xFFFFFFFF);
            mPaint.setStrokeWidth(1.8f * mDensity);
            mPaint.setStrokeCap(Paint.Cap.SQUARE);
            setClickable(true);
        }

        void setClearMode(boolean clearMode) {
            if (mClearMode != clearMode) {
                mClearMode = clearMode;
                invalidate();
            }
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float cx = getWidth() * 0.5f;
            float cy = getHeight() * 0.5f;
            if (mClearMode) {
                float s = 6f * mDensity;
                canvas.drawLine(cx - s, cy - s, cx + s, cy + s, mPaint);
                canvas.drawLine(cx + s, cy - s, cx - s, cy + s, mPaint);
            } else {
                float r = 6.2f * mDensity;
                float lx = cx - 1.5f * mDensity;
                float ly = cy - 1.5f * mDensity;
                canvas.drawCircle(lx, ly, r, mPaint);
                canvas.drawLine(lx + r * 0.72f, ly + r * 0.72f, cx + 8f * mDensity, cy + 8f * mDensity, mPaint);
            }
        }
    }

    /**
     * 3D Camera flip container for the full-screen 4x7 WP 8.1 Jump List overlay.
     */
    private final class JumpList3DContainer extends FrameLayout {
        private final Camera mCamera = new Camera();
        private final Matrix mMatrix = new Matrix();
        private float mProgress = 0f;

        JumpList3DContainer(Context context) {
            super(context);
            mCamera.setLocation(0f, 0f, -10f * mDensity);
        }

        void setCameraProgress(float progress) {
            mProgress = Math.max(0f, Math.min(1f, progress));
            setAlpha(mProgress);
            invalidate();
        }

        @Override
        protected void dispatchDraw(Canvas canvas) {
            int w = getWidth();
            int h = getHeight();
            if (w <= 0 || h <= 0) {
                return;
            }
            if (mProgress < 0.999f) {
                float cx = w * 0.5f;
                float cy = h * 0.5f;
                float scale = 0.86f + 0.14f * mProgress;
                float rotX = (1f - mProgress) * 28f;
                canvas.save();
                mCamera.save();
                mCamera.rotateX(rotX);
                mCamera.getMatrix(mMatrix);
                mCamera.restore();
                mMatrix.preTranslate(-cx, -cy);
                mMatrix.postTranslate(cx, cy);
                canvas.concat(mMatrix);
                canvas.scale(scale, scale, cx, cy);
                super.dispatchDraw(canvas);
                canvas.restore();
            } else {
                super.dispatchDraw(canvas);
            }
        }
    }
}
