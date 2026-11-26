package vn.aimap.android.app

import android.os.Bundle
import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugins.GeneratedPluginRegistrant
import com.google.firebase.FirebaseApp
import com.google.firebase.analytics.FirebaseAnalytics
import com.google.firebase.remoteconfig.FirebaseRemoteConfig
import com.google.firebase.appcheck.playintegrity.PlayIntegrityAppCheckProviderFactory
import com.pairip.PairIP
import com.baseflow.geolocator.GeolocatorPlugin
import org.maplibre.android.plugins.offline.OfflineManagerPlugin
import dev.fluttercommunity.plus.share.SharePlusPlugin
import io.flutter.plugins.urllauncher.UrlLauncherPlugin
import io.flutter.plugins.imagepicker.ImagePickerPlugin
import io.flutter.plugins.webviewflutter.WebViewFlutterPlugin
import com.tekartik.sqflite.SqflitePlugin

class MainActivity : FlutterActivity() {

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        GeneratedPluginRegistrant.registerWith(flutterEngine)
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        // Initialize Firebase before Flutter engine
        FirebaseApp.initializeApp(this)

        // Set AppCheck provider
        FirebaseApp.getInstance().setAppCheckProviderFactory(
            PlayIntegrityAppCheckProviderFactory()
        )

        // Initialize Remote Config
        val remoteConfig = FirebaseRemoteConfig.getInstance()
        remoteConfig.setDefaultsAsync(com.google.firebase.remoteconfig.FirebaseRemoteConfigSettings.Builder()
            .setMinimumFetchIntervalInSeconds(3600)
            .build())

        // Initialize PairIP license check (optional)
        // PairIP.init(this)

        super.onCreate(savedInstanceState)
    }

    override fun onNewIntent(intent: android.content.Intent?) {
        super.onNewIntent(intent)
        // Handle deep links
    }
}