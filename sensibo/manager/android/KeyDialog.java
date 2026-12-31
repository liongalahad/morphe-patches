package app.sensibo.morphe.key;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.RippleDrawable;
import android.view.Gravity;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/** Presentation shared by every API key action in settings. */
final class KeyDialog {
    private KeyDialog() {}

    static AlertDialog create(Activity owner, String title, CharSequence message, String action,
                              Runnable accept, boolean allowCancel) {
        boolean night = (owner.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                == Configuration.UI_MODE_NIGHT_YES;
        int theme = night ? android.R.style.Theme_Material_Dialog_Alert
                : android.R.style.Theme_Material_Light_Dialog_Alert;
        int ink = night ? 0xfffafafa : MorpheSettings.INK;
        int accent = night ? 0xff50ddbf : 0xff007d68;
        LinearLayout content = new LinearLayout(owner);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(dp(owner, 20), dp(owner, 22), dp(owner, 20), dp(owner, 12));

        TextView heading = label(owner, title, 18, ink, "Regular");
        heading.setAccessibilityHeading(true);
        content.addView(heading, -1, -2);

        TextView body = label(owner, message, 14, ink, "Regular");
        body.setPadding(0, dp(owner, 8), 0, dp(owner, 18));
        content.addView(body, -1, -2);

        // Scroll the whole card on a short display or with enlarged system text.
        ScrollView scroll = new ScrollView(owner);
        scroll.addView(content);
        AlertDialog dialog = new AlertDialog.Builder(owner, theme).setView(scroll).create();
        dialog.setOwnerActivity(owner);
        Button primary = button(owner, action, Color.WHITE);
        primary.setBackground(new RippleDrawable(ColorStateList.valueOf(0x35ffffff),
                rounded(owner, accent, 24), null));
        // Use dark lettering on the lighter mint action in night mode.
        if (night) primary.setTextColor(MorpheSettings.INK);
        primary.setOnClickListener(view -> {
            try {
                if (accept != null) accept.run();
            } finally {
                dialog.dismiss();
            }
        });
        content.addView(primary, -1, -2);
        if (allowCancel) {
            Button cancel = button(owner, "Cancel", accent);
            cancel.setBackground(new RippleDrawable(ColorStateList.valueOf(0x2421c1a2),
                    rounded(owner, Color.TRANSPARENT, 24), null));
            cancel.setOnClickListener(view -> dialog.dismiss());
            content.addView(cancel, -1, -2);
        }
        if (dialog.getWindow() != null) {
            dialog.getWindow().setBackgroundDrawable(new InsetDrawable(
                    rounded(owner, night ? 0xff242424 : MorpheSettings.SURFACE, 10), dp(owner, 12)));
        }
        return dialog;
    }

    private static TextView label(Activity owner, CharSequence text, int size, int color, String weight) {
        TextView view = new TextView(owner);
        view.setText(text);
        view.setTextSize(size);
        view.setTextColor(color);
        view.setTypeface(font(owner, weight));
        view.setGravity(Gravity.CENTER);
        view.setIncludeFontPadding(false);
        return view;
    }

    private static Button button(Activity owner, String text, int color) {
        Button button = new Button(owner);
        button.setText(text);
        button.setTextSize(14);
        button.setTextColor(color);
        button.setAllCaps(false);
        button.setLetterSpacing(0);
        button.setTypeface(font(owner, "SemiBold"));
        button.setMinHeight(dp(owner, 48));
        button.setMinimumHeight(dp(owner, 48));
        button.setPadding(dp(owner, 12), dp(owner, 8), dp(owner, 12), dp(owner, 8));
        button.setStateListAnimator(null);
        button.setBackgroundTintList(null);
        return button;
    }

    private static Typeface font(Activity owner, String weight) {
        return Typeface.createFromAsset(owner.getAssets(), "flutter_assets/lib/assets/fonts/Montserrat-" + weight + ".ttf");
    }

    private static GradientDrawable rounded(Activity owner, int color, int radius) {
        GradientDrawable shape = new GradientDrawable();
        shape.setColor(color);
        shape.setCornerRadius(dp(owner, radius));
        return shape;
    }

    private static int dp(Activity owner, int value) {
        return Math.round(value * owner.getResources().getDisplayMetrics().density);
    }
}
