package app.sensibo.morphe.key;

import android.app.Activity;
import android.app.Dialog;
import android.content.Intent;
import android.graphics.Color;
import android.view.View;
import android.view.Window;
import android.view.WindowInsetsController;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

/** Retains the native Morphe root above its Flutter host while the picker changes routes. */
final class MorpheRoot {
    final Activity owner;
    private final Dialog dialog;
    private final TextView status;
    private final View keyRow;
    private static MorpheRoot active;
    private android.app.AlertDialog returnDialog;

    static boolean enterFromDialog(Activity owner, android.app.AlertDialog source) {
        if (active == null || active.owner != owner) {
            source.dismiss();
            return false;
        }
        active.returnDialog = source;
        NativeApiKeys.enter(active);
        return true;
    }

    static void open(Activity owner) {
        if(owner==null || owner.isFinishing() || owner.isDestroyed()) return;
        if(active==null || active.owner!=owner) active=new MorpheRoot(owner);
        active.show();
    }

    private MorpheRoot(Activity activity) {
        owner=activity;
        dialog=new Dialog(owner,android.R.style.Theme_Material_Light_NoActionBar);
        var ui=new MorpheUi(dialog.getContext());
        var page=ui.page("Morphe",this::close);
        var scroll=new ScrollView(ui);var list=new LinearLayout(ui);
        list.setOrientation(LinearLayout.VERTICAL);scroll.addView(list);page.addView(scroll,-1,-1);
        status=ui.text("",14,0xff5c5c5c,"Regular");
        keyRow=ui.row(list,"Sensibo API key",status,()->NativeApiKeys.enter(this)).getChildAt(0);
        ui.row(list,"Background permissions",()->MorpheSettings.open(owner,"Background permissions"));
        if(MorpheSettings.additions!=null) MorpheSettings.additions.appendRows(owner,list);
        dialog.setContentView(page);
        Window window=dialog.getWindow();
        window.setDecorFitsSystemWindows(false);
        window.setStatusBarColor(Color.TRANSPARENT);window.setNavigationBarColor(Color.TRANSPARENT);
        window.setWindowAnimations(0);
        window.getInsetsController().setSystemBarsAppearance(WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS,
                WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS);
        dialog.setCancelable(false);
        dialog.setOnKeyListener((ignored,code,event)->{
            if(code!=android.view.KeyEvent.KEYCODE_BACK)return false;
            if(event.getAction()==android.view.KeyEvent.ACTION_UP)close();
            return true;
        });
        if(android.os.Build.VERSION.SDK_INT>=33) {
            window.getOnBackInvokedDispatcher().registerOnBackInvokedCallback(
                    android.window.OnBackInvokedDispatcher.PRIORITY_DEFAULT,this::close);
        }
        dialog.setOnDismissListener(ignored->{if(active==this)active=null;});
    }

    private void close(){if(NativeApiKeys.canCloseParent(this))dialog.dismiss();}
    void show(){
        String label=ActiveKey.refresh(owner);status.setText(label);
        keyRow.setContentDescription("Sensibo API key, "+label);dialog.show();
        if (returnDialog != null) {
            returnDialog.show();
            returnDialog = null;
        }
    }
    void afterDraw(Runnable action){
        View decor=dialog.getWindow().getDecorView();
        decor.getViewTreeObserver().registerFrameCommitCallback(action);
        decor.invalidate();
    }
    void afterPickerFrame(Runnable action) {
        // Completion is signalled by Flutter during a frame. Allow its scene
        // to reach the raster thread before exposing the host's SurfaceView.
        View decor=owner.getWindow().getDecorView();
        decor.postOnAnimation(()->decor.postOnAnimation(action));
    }
    void hide(){
        if (returnDialog != null) returnDialog.hide();
        dialog.hide();
    }
    void dispatch(Intent intent) throws ReflectiveOperationException {
        // Sensibo 6029 exposes the Flutter embedding's public onNewIntent.
        owner.getClass().getMethod("onNewIntent",Intent.class).invoke(owner,intent);
    }
}
