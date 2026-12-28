package academy;

import android.app.Activity;
import android.app.AlertDialog;
import android.os.Build;
import android.os.Bundle;
import android.view.WindowManager;
import android.widget.FrameLayout;

public final class MainActivity extends Activity {
    private GameView game;
    private boolean resumed;
    @Override public void onCreate(Bundle saved) {
        super.onCreate(saved);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        try {
            game = new GameView(this);
            FrameLayout root = new FrameLayout(this); root.setBackgroundColor(0xff301634);
            root.addView(game, new FrameLayout.LayoutParams(-1, -1));
            root.setOnApplyWindowInsetsListener((v, insets) -> {
                int left = insets.getSystemWindowInsetLeft(), top = insets.getSystemWindowInsetTop();
                int right = insets.getSystemWindowInsetRight(), bottom = insets.getSystemWindowInsetBottom();
                if (Build.VERSION.SDK_INT >= 28 && insets.getDisplayCutout() != null) {
                    left = Math.max(left, insets.getDisplayCutout().getSafeInsetLeft());
                    top = Math.max(top, insets.getDisplayCutout().getSafeInsetTop());
                    right = Math.max(right, insets.getDisplayCutout().getSafeInsetRight());
                    bottom = Math.max(bottom, insets.getDisplayCutout().getSafeInsetBottom());
                }
                v.setPadding(left, top, right, bottom); return insets;
            });
            setContentView(root); root.requestApplyInsets();
            if (Build.VERSION.SDK_INT >= 33) getOnBackInvokedDispatcher().registerOnBackInvokedCallback(0, () -> game.back());
        } catch (RuntimeException e) {
            new AlertDialog.Builder(this).setTitle("Romance Academy 7").setMessage(e.toString()).setPositiveButton(android.R.string.ok, (d, w) -> finish()).show();
        }
    }
    @Override public void onResume() { super.onResume(); resumed = true; if (game != null && hasWindowFocus()) game.resume(); }
    @Override public void onPause() { resumed = false; if (game != null) game.pause(); super.onPause(); }
    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (game == null) return;
        if (focused && resumed) game.resume(); else game.pause();
    }
    @Override public void onDestroy() { if (game != null) game.close(); super.onDestroy(); }
    @Override public void onBackPressed() { if (game != null) game.back(); else super.onBackPressed(); }
    @Override public void onTrimMemory(int level) { super.onTrimMemory(level); if (game != null && level >= TRIM_MEMORY_RUNNING_LOW) game.trim(); }
}
