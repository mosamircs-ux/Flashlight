# Keep Android components & widgets
-keep public class com.luminatorch.flashlight.widgets.** { *; }
-keep public class com.luminatorch.flashlight.tiles.** { *; }

# Keep Google Mobile Ads SDK classes (SDK also bundles its own consumer rules)
-keep class com.google.android.gms.ads.** { *; }
-dontwarn com.google.android.gms.ads.**

# WorkManager (pulled in by the Mobile Ads SDK) creates its Room database by
# reflection; R8 must not strip or rename it or the app crashes at startup.
-keep class * extends androidx.room.RoomDatabase { *; }
-keep class androidx.work.impl.WorkDatabase { *; }
-keep class androidx.work.impl.WorkDatabase_Impl { *; }
-keep class androidx.startup.InitializationProvider { *; }
-keep class * implements androidx.startup.Initializer { *; }
-dontwarn androidx.room.**
