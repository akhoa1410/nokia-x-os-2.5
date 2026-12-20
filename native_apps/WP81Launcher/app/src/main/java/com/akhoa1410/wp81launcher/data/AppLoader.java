package com.akhoa1410.wp81launcher.data;

import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;

import com.akhoa1410.wp81launcher.model.AppInfo;

import java.text.Collator;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/**
 * Asynchronously loads launchable activities from PackageManager on API 18
 * without blocking the UI thread.
 */
public final class AppLoader {
    public interface Callback {
        void onAppsLoaded(List<AppInfo> sortedApps, Map<String, AppInfo> lookup);
    }

    private final Context mContext;
    private final Handler mMainHandler;
    private final String mSelfPackage;
    private final MetroIconPack mIconPack;

    public AppLoader(Context context) {
        mContext = context.getApplicationContext();
        mMainHandler = new Handler(Looper.getMainLooper());
        mSelfPackage = mContext.getPackageName();
        mIconPack = new MetroIconPack(mContext);
        mIconPack.preloadAllBuiltInIcons();
    }

    public MetroIconPack getIconPack() {
        return mIconPack;
    }

    public void loadAsync(final Callback callback) {
        Thread worker = new Thread(new Runnable() {
            @Override
            public void run() {
                final List<AppInfo> apps = new ArrayList<AppInfo>();
                final Map<String, AppInfo> lookup = new HashMap<String, AppInfo>();
                PackageManager pm = mContext.getPackageManager();

                Intent mainIntent = new Intent(Intent.ACTION_MAIN, null);
                mainIntent.addCategory(Intent.CATEGORY_LAUNCHER);
                List<ResolveInfo> resolved = pm.queryIntentActivities(mainIntent, 0);
                if (resolved != null) {
                    for (int i = 0; i < resolved.size(); i++) {
                        ResolveInfo ri = resolved.get(i);
                        if (ri == null || ri.activityInfo == null) {
                            continue;
                        }
                        String pkg = ri.activityInfo.packageName;
                        if (mSelfPackage.equals(pkg)) {
                            continue;
                        }
                        String cls = ri.activityInfo.name;
                        CharSequence rawLabel = ri.loadLabel(pm);
                        String label = rawLabel != null ? rawLabel.toString() : pkg;
                        Drawable originalIcon = null;
                        try {
                            originalIcon = ri.loadIcon(pm);
                        } catch (Throwable ignored) {
                        }
                        Bitmap metroBmp = mIconPack.resolveBitmap(pkg, cls, label, originalIcon);
                        Drawable metroIcon = mIconPack.resolveIcon(pkg, cls, label, originalIcon);
                        AppInfo info = new AppInfo(pkg, cls, label, metroIcon);
                        if (metroBmp != null) {
                            MetroIconPack.putCachedBitmap(info.getComponentKey(), metroBmp);
                            MetroIconPack.putCachedBitmap(pkg, metroBmp);
                        }
                        apps.add(info);
                        lookup.put(info.getComponentKey(), info);
                    }
                }

                final Collator collator = Collator.getInstance(Locale.getDefault());
                collator.setStrength(Collator.PRIMARY);
                Collections.sort(apps, new Comparator<AppInfo>() {
                    @Override
                    public int compare(AppInfo a, AppInfo b) {
                        int sec = a.sectionKey.compareTo(b.sectionKey);
                        if (sec != 0) {
                            if ("#".equals(a.sectionKey)) return -1;
                            if ("#".equals(b.sectionKey)) return 1;
                            return sec;
                        }
                        return collator.compare(a.label, b.label);
                    }
                });

                mMainHandler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (callback != null) {
                            callback.onAppsLoaded(apps, lookup);
                        }
                    }
                });
            }
        }, "WP81AppLoader");
        worker.setPriority(Thread.NORM_PRIORITY - 1);
        worker.start();
    }
}
