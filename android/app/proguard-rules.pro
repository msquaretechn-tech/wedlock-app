# Wedlock — ProGuard / R8 keep rules
# Save as: android/app/proguard-rules.pro
#
# Starting point for issue 25. The libraries in this build that are known to need
# keep rules are covered. Add to it if a reflective call fails after enabling R8.
# Symptoms to watch for: a screen that works in debug and crashes in release,
# a JSON model that comes back with null fields, a plugin that silently does nothing.

# ---- Flutter ----
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }
-dontwarn io.flutter.embedding.**

# ---- Stripe ----
# The payment sheet and 3DS2 use reflection heavily.
-keep class com.stripe.android.** { *; }
-keep class com.stripe.android.pushProvisioning.** { *; }
-dontwarn com.stripe.android.**

# ---- ZEGOCLOUD (calling, in-app messaging, push) ----
-keep class im.zego.** { *; }
-keep class **.zego.** { *; }
-dontwarn im.zego.**

# ---- Firebase and Google Play services ----
-keep class com.google.firebase.** { *; }
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.firebase.**
-dontwarn com.google.android.gms.**

# ---- Models serialised to or from JSON ----
# Replace with your own model package. Without this, field names are renamed and
# every API response deserialises to nulls, which is the most common R8 regression.
# -keep class au.com.wedlock.models.** { *; }

# ---- Kotlin ----
-keepclassmembers class kotlin.Metadata { public <methods>; }
-dontwarn kotlin.**

# ---- Keep annotations and signatures that reflection depends on ----
-keepattributes *Annotation*, Signature, InnerClasses, EnclosingMethod
-keepattributes SourceFile, LineNumberTable

# ---- Keep native method names ----
-keepclasseswithmembernames class * {
    native <methods>;
}

# ---- Enum values(), used by many plugins ----
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}

# ---- Parcelables ----
-keepclassmembers class * implements android.os.Parcelable {
    public static final ** CREATOR;
}
