package app.sensibo.morphe.key;

import android.app.Activity;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.drawable.RippleDrawable;
import android.view.Gravity;
import android.view.View;
import android.view.WindowInsets;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;

/** Reserves a footer below the Flutter surface so the native Add button stays reachable. */
final class KeyPickerFooter extends LinearLayout {
    private final FrameLayout content;
    private final View surface;
    private final int originalBottom;

    static KeyPickerFooter show(Activity owner, Runnable clear) {
        FrameLayout content = owner.findViewById(android.R.id.content);
        if (content == null || content.getChildCount() == 0) return null;
        View surface = content.getChildAt(0);
        if (!(surface.getLayoutParams() instanceof FrameLayout.LayoutParams)) return null;
        return new KeyPickerFooter(owner, content, surface, clear);
    }

    private KeyPickerFooter(Activity owner, FrameLayout content, View surface, Runnable clear) {
        super(owner);
        this.content = content;
        this.surface = surface;
        originalBottom = ((FrameLayout.LayoutParams) surface.getLayoutParams()).bottomMargin;
        boolean night = (getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                == Configuration.UI_MODE_NIGHT_YES;
        setBackgroundColor(night ? 0xff242424 : MorpheSettings.SURFACE);
        int accent = night ? 0xff50ddbf : 0xff007d68;
        Button button = KeyDialog.button(owner, "Clear saved API key", accent);
        button.setBackground(new RippleDrawable(ColorStateList.valueOf(0x2421c1a2),
                KeyDialog.rounded(owner, Color.TRANSPARENT, 24), null));
        button.setOnClickListener(view -> clear.run());
        addView(button, -1, -2);
        int horizontal = KeyDialog.dp(owner, 16);
        int vertical = KeyDialog.dp(owner, 4);
        setPadding(horizontal, vertical, horizontal, vertical);
        setOnApplyWindowInsetsListener((view, insets) -> {
            var bars = insets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
            int[] location = new int[2];
            content.getLocationInWindow(location);
            int gap = Math.max(0, content.getRootView().getHeight() - location[1] - content.getHeight());
            setPadding(horizontal + bars.left, vertical, horizontal + bars.right,
                    vertical + Math.max(0, bars.bottom - gap));
            return insets;
        });
        addOnLayoutChangeListener((v, l, t, r, b, oldL, oldT, oldR, oldB) -> resize(originalBottom + b - t));
        content.addView(this, new FrameLayout.LayoutParams(-1, -2, Gravity.BOTTOM));
        requestApplyInsets();
    }

    void remove() {
        content.removeView(this);
        resize(originalBottom);
    }

    private void resize(int margin) {
        var layout = (FrameLayout.LayoutParams) surface.getLayoutParams();
        if (layout.bottomMargin != margin) {
            layout.bottomMargin = margin;
            surface.setLayoutParams(layout);
        }
    }
}
