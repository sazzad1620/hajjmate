# Room creates its generated database by reflection, so R8 must keep the
# constructor. WorkManager (used by native_geofence) crashes on launch without it.
-keep class * extends androidx.room.RoomDatabase { <init>(); }
