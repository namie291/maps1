# Flutter wrapper
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.**  { *; }
-keep class io.flutter.util.**  { *; }
-keep class io.flutter.view.**  { *; }
-keep class io.flutter.**  { *; }
-keep class io.flutter.plugins.** { *; }

# Firebase
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Google Play Services
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.android.gms.**

# MapLibre
-keep class org.maplibre.** { *; }
-dontwarn org.maplibre.**

# SQLite
-keep class org.sqlite.** { *; }
-keep class org.xerial.sqlite.** { *; }
-dontwarn org.sqlite.**
-dontwarn org.xerial.sqlite.**

# Geolocator
-keep class com.baseflow.geolocator.** { *; }
-dontwarn com.baseflow.geolocator.**

# Share Plus
-keep class dev.fluttercommunity.plus.share.** { *; }
-dontwarn dev.fluttercommunity.plus.share.**

# WebView Flutter
-keep class io.flutter.plugins.webviewflutter.** { *; }
-dontwarn io.flutter.plugins.webviewflutter.**

# Image Picker
-keep class io.flutter.plugins.imagepicker.** { *; }
-dontwarn io.flutter.plugins.imagepicker.**

# URL Launcher
-keep class io.flutter.plugins.urllauncher.** { *; }
-dontwarn io.flutter.plugins.urllauncher.**

# Kotlin coroutines
-keepclassmembers class kotlinx.coroutines.** { *; }

# PairIP (if used)
# -keep class com.pairip.** { *; }
# -dontwarn com.pairip.**

# Lottie
-keep class com.airbnb.lottie.** { *; }
-dontwarn com.airbnb.lottie.**

# Keep annotations
-keepattributes *Annotation*
-keepattributes Signature
-keepattributes EnclosingMethod

# Keep native method names
-keepclasseswithmembernames class * {
    native <methods>;
}

# Keep setters in Views so that animations can still work.
# see http://proguard.sourceforge.net/manual/examples.html#beans
-keepclassmembers public class * extends android.view.View {
   void set*(***);
   *** get*();
}

# We want to keep methods in Activity that could be used in the XML attribute onClick
-keepclassmembers class * extends android.app.Activity {
   public void *(android.view.View);
}

# Keep enumeration classes
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

# Keep Parcelable implementations
-keep class * implements android.os.Parcelable {
  public static final android.os.Parcelable$Creator *;
}

# Keep Room database (if used)
-keep class * extends androidx.room.RoomDatabase { *; }

# Keep WorkManager
-keep class androidx.work.** { *; }
-dontwarn androidx.work.**

# Keep OkHttp
-keep class okhttp3.** { *; }
-keep class okio.** { *; }
-dontwarn okhttp3.**
-dontwarn okio.**

# Keep Gson
-keep class com.google.gson.** { *; }
-dontwarn com.google.gson.**

# Keep Kotlin standard library
-keep class kotlin.** { *; }
-dontwarn kotlin.**

# Keep all Flutter/Dart generated code
-keep class * extends io.flutter.embedding.engine.FlutterEngine { *; }
-keep class * extends io.flutter.plugin.common.PluginRegistry { *; }

# Prevent optimization of specific classes
-optimizations !code/simplification/arithmetic

# Keep line numbers for debugging
-keepattributes SourceFile,LineNumberTable

# If you're using webview, keep the JS interface
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}