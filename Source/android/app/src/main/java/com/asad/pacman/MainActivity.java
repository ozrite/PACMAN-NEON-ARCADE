// Minimal offline Android WebView host. Game code is in ../assets/index.html.
package com.asad.pacman;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.graphics.Color;
import android.os.Bundle;
import android.webkit.WebView;

public class MainActivity extends Activity {
    private WebView gameView;

    @SuppressLint("SetJavaScriptEnabled")
    @Override protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        gameView = new WebView(this);
        gameView.setBackgroundColor(Color.BLACK);
        gameView.getSettings().setJavaScriptEnabled(true);
        gameView.getSettings().setDomStorageEnabled(true);
        gameView.getSettings().setAllowFileAccess(true);
        gameView.getSettings().setAllowContentAccess(false);
        gameView.setContentDescription("Pac-Man by Asad Rashid");
        setContentView(gameView);
        getWindow().setStatusBarColor(Color.BLACK);
        gameView.loadUrl("file:///android_asset/index.html");
    }

    @Override protected void onDestroy() {
        if (gameView != null) gameView.destroy();
        super.onDestroy();
    }
}
