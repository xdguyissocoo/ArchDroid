package com.antigem.archdroid;

import android.app.Activity;
import android.content.Intent;
import android.os.Bundle;
import android.util.Log;
import android.view.View;
import android.widget.Button;
import android.widget.TextView;
import java.util.logging.Logger;

/**
 * Minimal ArchDroid launcher activity. In the full app this would handle
 * profile selection, but for the skeleton it simply starts the
 * ChrootBrokerService and finishes.
 */
public class ArchDroidActivity extends Activity {

    private static final String TAG = "ArchDroid";

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Log.i(TAG, "ArchDroid activity created");

        // Immediately start the background broker service
        Intent svc = new Intent(this, ChrootBrokerService.class);
        startService(svc);

        // Minimal UI: just show a log-friendly message and finish
        // (In a full release, this would be a full-profile-builder UI)
        setResult(RESULT_OK);
        finish();
    }
}