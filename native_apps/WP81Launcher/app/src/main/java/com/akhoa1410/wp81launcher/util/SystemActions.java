package com.akhoa1410.wp81launcher.util;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.IBinder;
import android.provider.Settings;
import android.widget.Toast;

import java.lang.reflect.Method;

/**
 * Pure Android API 18 system helpers (App Launch, App Info, System Recents toggle).
 */
public final class SystemActions {
    private static final String ACTION_TOGGLE_RECENTS = "com.android.systemui.recent.action.TOGGLE_RECENTS";
    private static final String SYSTEMUI_PKG = "com.android.systemui";
    private static final String RECENTS_ACTIVITY = "com.android.systemui.recent.RecentsActivity";

    private SystemActions() {
    }

    public static Intent buildLaunchIntent(String packageName, String className) {
        Intent intent = new Intent(Intent.ACTION_MAIN);
        intent.addCategory(Intent.CATEGORY_LAUNCHER);
        intent.setComponent(new ComponentName(packageName, className));
        intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_RESET_TASK_IF_NEEDED);
        return intent;
    }

    public static void openAppInfo(Context context, String packageName) {
        try {
            Intent intent = new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS);
            intent.setData(Uri.fromParts("package", packageName, null));
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(intent);
        } catch (Throwable t) {
            Toast.makeText(context, packageName, Toast.LENGTH_SHORT).show();
        }
    }

    public static void uninstallApp(Context context, String packageName) {
        try {
            Intent intent = new Intent(Intent.ACTION_DELETE);
            intent.setData(Uri.fromParts("package", packageName, null));
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(intent);
        } catch (Throwable t) {
            Toast.makeText(context, packageName, Toast.LENGTH_SHORT).show();
        }
    }

    /**
     * Triggers Android 4.3 system multitasking (Recents) reliably on Nokia X / AOSP SystemUI:
     *   1) IStatusBarService.toggleRecentApps() via ServiceManager reflection
     *   2) Fallback to starting com.android.systemui.recent.RecentsActivity directly
     *   3) Fallback to broadcast com.android.systemui.recent.action.TOGGLE_RECENTS
     */
    public static void toggleRecents(Context context) {
        if (context == null) {
            return;
        }
        try {
            Class<?> serviceManager = Class.forName("android.os.ServiceManager");
            Method getService = serviceManager.getMethod("getService", String.class);
            IBinder binder = (IBinder) getService.invoke(null, "statusbar");
            if (binder != null) {
                Class<?> stubClass = Class.forName("com.android.internal.statusbar.IStatusBarService$Stub");
                Method asInterface = stubClass.getMethod("asInterface", IBinder.class);
                Object statusBarService = asInterface.invoke(null, binder);
                if (statusBarService != null) {
                    Method toggle = statusBarService.getClass().getMethod("toggleRecentApps");
                    toggle.invoke(statusBarService);
                    return;
                }
            }
        } catch (Throwable ignored) {
        }

        try {
            Intent intent = new Intent(ACTION_TOGGLE_RECENTS);
            intent.setComponent(new ComponentName(SYSTEMUI_PKG, RECENTS_ACTIVITY));
            intent.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_EXCLUDE_FROM_RECENTS);
            context.startActivity(intent);
            return;
        } catch (Throwable ignored) {
        }

        try {
            Intent broadcast = new Intent(ACTION_TOGGLE_RECENTS);
            broadcast.setPackage(SYSTEMUI_PKG);
            context.sendBroadcast(broadcast);
        } catch (Throwable ignored) {
        }
    }
}
