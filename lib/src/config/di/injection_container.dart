import 'package:hajjmate/src/features/group/domain/usecases/find_group_use_case.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/membership_bloc.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/member_action_bloc.dart';
import 'package:hajjmate/src/features/group/domain/usecases/watch_membership_use_case.dart';
import 'package:hajjmate/src/features/group/domain/usecases/remove_member_use_case.dart';
import 'package:hajjmate/src/features/group/domain/usecases/leave_group_use_case.dart';
import 'package:hajjmate/src/features/language/data/repositories/shared_preferences_language_repository.dart';
import 'package:hajjmate/src/features/language/domain/repositories/language_repository.dart';
import 'package:hajjmate/src/features/language/presentation/bloc/language_bloc.dart';
import 'package:hajjmate/src/features/sos/domain/usecases/send_sos_use_case.dart';
import 'package:hajjmate/src/features/sos/presentation/bloc/sos_bloc.dart';
import 'package:hajjmate/src/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:hajjmate/src/features/checklist/domain/usecases/set_task_done_use_case.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/my_tasks_bloc.dart';
import 'package:hajjmate/src/features/checklist/data/repositories/firestore_task_repository.dart';
import 'package:hajjmate/src/features/checklist/domain/repositories/task_repository.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';
import 'package:hajjmate/src/features/checklist/domain/usecases/create_task_use_case.dart';
import 'package:hajjmate/src/features/checklist/domain/usecases/delete_task_use_case.dart';
import 'package:hajjmate/src/features/checklist/domain/usecases/update_task_use_case.dart';
import 'package:hajjmate/src/features/checklist/domain/usecases/watch_tasks_use_case.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/task_form_bloc.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/task_list_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:get_it/get_it.dart';
import 'package:hajjmate/src/core/errors/error_handler.dart';
import 'package:hajjmate/src/features/alerts/data/repositories/realtime_alert_repository.dart';
import 'package:hajjmate/src/features/alerts/data/services/foreground_alert_monitor_service.dart';
import 'package:hajjmate/src/features/alerts/domain/repositories/alert_repository.dart';
import 'package:hajjmate/src/features/alerts/domain/services/alert_monitor_service.dart';
import 'package:hajjmate/src/features/alerts/domain/usecases/start_alert_monitoring_use_case.dart';
import 'package:hajjmate/src/features/alerts/domain/usecases/stop_alert_monitoring_use_case.dart';
import 'package:hajjmate/src/features/alerts/domain/usecases/watch_alerts_use_case.dart';
import 'package:hajjmate/src/features/alerts/presentation/bloc/alert_list_bloc.dart';
import 'package:hajjmate/src/features/alerts/presentation/bloc/alert_monitor_bloc.dart';
import 'package:hajjmate/src/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:hajjmate/src/features/auth/data/repositories/firebase_auth_repository.dart';
import 'package:hajjmate/src/features/auth/domain/repositories/auth_repository.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/forgot_password_use_case.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/login_use_case.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/sign_out_use_case.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/sign_up_use_case.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/forgot_password_bloc.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/login_bloc.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/sign_out_bloc.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/sign_up_bloc.dart';
import 'package:hajjmate/src/features/group/data/repositories/firestore_group_repository.dart';
import 'package:hajjmate/src/features/group/domain/entities/join_code.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_repository.dart';
import 'package:hajjmate/src/features/group/domain/usecases/create_group_use_case.dart';
import 'package:hajjmate/src/features/group/domain/usecases/get_group_use_case.dart';
import 'package:hajjmate/src/features/group/domain/usecases/join_group_use_case.dart';
import 'package:hajjmate/src/features/group/domain/usecases/watch_group_members_use_case.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_bloc.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_form_bloc.dart';
import 'package:hajjmate/src/features/group/data/repositories/realtime_group_access_repository.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_access_repository.dart';
import 'package:hajjmate/src/features/group/domain/usecases/ensure_group_access_use_case.dart';
import 'package:hajjmate/src/features/map/presentation/bloc/group_map_bloc.dart';
import 'package:hajjmate/src/features/map/presentation/bloc/own_position_bloc.dart';
import 'package:hajjmate/src/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:hajjmate/src/features/tracking/data/repositories/realtime_location_repository.dart';
import 'package:hajjmate/src/features/tracking/data/services/foreground_location_sharing_service.dart';
import 'package:hajjmate/src/features/tracking/data/services/geolocator_device_location_provider.dart';
import 'package:hajjmate/src/features/tracking/domain/repositories/location_repository.dart';
import 'package:hajjmate/src/features/tracking/domain/services/device_location_provider.dart';
import 'package:hajjmate/src/features/tracking/domain/services/location_sharing_service.dart';
import 'package:hajjmate/src/features/tracking/domain/usecases/get_sharing_status_use_case.dart';
import 'package:hajjmate/src/features/tracking/domain/usecases/start_location_sharing_use_case.dart';
import 'package:hajjmate/src/features/tracking/domain/usecases/stop_location_sharing_use_case.dart';
import 'package:hajjmate/src/features/tracking/domain/usecases/watch_group_locations_use_case.dart';
import 'package:hajjmate/src/features/tracking/domain/usecases/watch_own_position_use_case.dart';
import 'package:hajjmate/src/features/tracking/presentation/bloc/location_sharing_bloc.dart';
import 'package:hajjmate/src/features/place_search/data/repositories/nominatim_place_repository.dart';
import 'package:hajjmate/src/features/place_search/domain/repositories/place_repository.dart';
import 'package:hajjmate/src/features/place_search/domain/usecases/search_places_use_case.dart';
import 'package:hajjmate/src/features/place_search/presentation/bloc/place_search_bloc.dart';
import 'package:http/http.dart' as http;
import 'package:hajjmate/src/features/zones/data/repositories/firestore_zone_repository.dart';
import 'package:hajjmate/src/features/zones/data/services/native_geofence_registry.dart';
import 'package:hajjmate/src/features/zones/data/services/shared_preferences_geofence_context_store.dart';
import 'package:hajjmate/src/features/zones/domain/repositories/zone_repository.dart';
import 'package:hajjmate/src/features/zones/domain/services/geofence_context_store.dart';
import 'package:hajjmate/src/features/zones/domain/services/geofence_registry.dart';
import 'package:hajjmate/src/features/zones/domain/usecases/clear_geofences_use_case.dart';
import 'package:hajjmate/src/features/zones/domain/usecases/request_geofence_permission_use_case.dart';
import 'package:hajjmate/src/features/zones/domain/usecases/sync_geofences_use_case.dart';
import 'package:hajjmate/src/features/zones/presentation/bloc/geofence_sync_bloc.dart';
import 'package:hajjmate/src/features/zones/domain/usecases/create_zone_use_case.dart';
import 'package:hajjmate/src/features/zones/domain/usecases/delete_zone_use_case.dart';
import 'package:hajjmate/src/features/zones/domain/usecases/update_zone_use_case.dart';
import 'package:hajjmate/src/features/zones/domain/usecases/watch_zones_use_case.dart';
import 'package:hajjmate/src/features/zones/presentation/bloc/zone_form_bloc.dart';
import 'package:hajjmate/src/features/zones/presentation/bloc/zone_list_bloc.dart';

final GetIt getIt = GetIt.instance;

void configureDependencies() {
  _registerCore();
  _registerAuth();
  _registerTracking();
  _registerMap();
  _registerZones();
  _registerPlaceSearch();
  _registerAlerts();
  _registerGroup();
  _registerChecklist();
  _registerLanguage();
  _registerSplash();
}

void _registerCore() {
  getIt
    ..registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance)
    ..registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance)
    ..registerLazySingleton<FirebaseDatabase>(() => FirebaseDatabase.instance)
    ..registerLazySingleton<ErrorHandler>(ErrorHandler.new);
}

void _registerAuth() {
  getIt
    ..registerLazySingleton<AuthRemoteDatasource>(
      () => AuthRemoteDatasource(getIt(), getIt()),
    )
    ..registerLazySingleton<AuthRepository>(
      () => FirebaseAuthRepository(getIt(), getIt()),
    )
    ..registerLazySingleton<LoginUseCase>(() => LoginUseCase(getIt()))
    ..registerLazySingleton<SignUpUseCase>(() => SignUpUseCase(getIt()))
    ..registerLazySingleton<ForgotPasswordUseCase>(
      () => ForgotPasswordUseCase(getIt()),
    )
    ..registerLazySingleton<GetCurrentUserUseCase>(
      () => GetCurrentUserUseCase(getIt()),
    )
    ..registerLazySingleton<SignOutUseCase>(() => SignOutUseCase(getIt()))
    ..registerFactory<LoginBloc>(() => LoginBloc(getIt()))
    ..registerFactory<SignUpBloc>(() => SignUpBloc(getIt()))
    ..registerFactory<ForgotPasswordBloc>(() => ForgotPasswordBloc(getIt()))
    ..registerFactory<SignOutBloc>(
      () => SignOutBloc(getIt(), getIt(), getIt()),
    );
}

void _registerTracking() {
  getIt
    ..registerLazySingleton<DeviceLocationProvider>(
      GeolocatorDeviceLocationProvider.new,
    )
    ..registerLazySingleton<LocationSharingService>(
      ForegroundLocationSharingService.new,
    )
    ..registerLazySingleton<LocationRepository>(
      () => RealtimeLocationRepository(getIt(), getIt()),
    )
    ..registerLazySingleton<StartLocationSharingUseCase>(
      () => StartLocationSharingUseCase(getIt(), getIt()),
    )
    ..registerLazySingleton<StopLocationSharingUseCase>(
      () => StopLocationSharingUseCase(getIt()),
    )
    ..registerLazySingleton<GetSharingStatusUseCase>(
      () => GetSharingStatusUseCase(getIt()),
    )
    ..registerLazySingleton<WatchGroupLocationsUseCase>(
      () => WatchGroupLocationsUseCase(getIt()),
    )
    ..registerLazySingleton<WatchOwnPositionUseCase>(
      () => WatchOwnPositionUseCase(getIt()),
    )
    ..registerFactory<LocationSharingBloc>(
      () => LocationSharingBloc(
        getIt(),
        getIt(),
        getIt(),
        getIt(),
        getIt<LocationSharingService>(),
      ),
    );
}

void _registerMap() {
  getIt
    ..registerFactory<GroupMapBloc>(() => GroupMapBloc(getIt(), getIt()))
    ..registerFactory<OwnPositionBloc>(() => OwnPositionBloc(getIt()));
}

void _registerPlaceSearch() {
  getIt
    ..registerLazySingleton<PlaceRepository>(
      () => NominatimPlaceRepository(http.Client(), getIt()),
    )
    ..registerLazySingleton<SearchPlacesUseCase>(
      () => SearchPlacesUseCase(getIt()),
    )
    ..registerFactory<PlaceSearchBloc>(() => PlaceSearchBloc(getIt()));
}

void _registerZones() {
  getIt
    ..registerLazySingleton<ZoneRepository>(
      () => FirestoreZoneRepository(getIt(), getIt()),
    )
    ..registerLazySingleton<WatchZonesUseCase>(() => WatchZonesUseCase(getIt()))
    ..registerLazySingleton<CreateZoneUseCase>(() => CreateZoneUseCase(getIt()))
    ..registerLazySingleton<UpdateZoneUseCase>(() => UpdateZoneUseCase(getIt()))
    ..registerLazySingleton<DeleteZoneUseCase>(() => DeleteZoneUseCase(getIt()))
    ..registerLazySingleton<GeofenceRegistry>(
      () => NativeGeofenceRegistry(getIt()),
    )
    ..registerLazySingleton<GeofenceContextStore>(
      SharedPreferencesGeofenceContextStore.new,
    )
    ..registerLazySingleton<SyncGeofencesUseCase>(
      () => SyncGeofencesUseCase(getIt(), getIt()),
    )
    ..registerLazySingleton<ClearGeofencesUseCase>(
      () => ClearGeofencesUseCase(getIt(), getIt()),
    )
    ..registerLazySingleton<RequestGeofencePermissionUseCase>(
      () => RequestGeofencePermissionUseCase(getIt()),
    )
    ..registerFactory<GeofenceSyncBloc>(
      () => GeofenceSyncBloc(getIt(), getIt(), getIt(), getIt()),
    )
    ..registerFactory<ZoneListBloc>(() => ZoneListBloc(getIt(), getIt()))
    ..registerFactory<ZoneFormBloc>(
      () => ZoneFormBloc(getIt(), getIt(), getIt(), getIt(), getIt()),
    );
}

void _registerAlerts() {
  getIt
    ..registerLazySingleton<AlertRepository>(
      () => RealtimeAlertRepository(getIt(), getIt()),
    )
    ..registerLazySingleton<AlertMonitorService>(
      ForegroundAlertMonitorService.new,
    )
    ..registerLazySingleton<WatchAlertsUseCase>(
      () => WatchAlertsUseCase(getIt()),
    )
    ..registerLazySingleton<StartAlertMonitoringUseCase>(
      () => StartAlertMonitoringUseCase(getIt()),
    )
    ..registerLazySingleton<StopAlertMonitoringUseCase>(
      () => StopAlertMonitoringUseCase(getIt()),
    )
    ..registerLazySingleton<SendSosUseCase>(
      () => SendSosUseCase(getIt(), getIt()),
    )
    ..registerFactory<SosBloc>(() => SosBloc(getIt(), getIt()))
    ..registerFactory<AlertListBloc>(() => AlertListBloc(getIt(), getIt()))
    ..registerFactory<AlertMonitorBloc>(
      () => AlertMonitorBloc(getIt(), getIt()),
    );
}

void _registerGroup() {
  getIt
    ..registerLazySingleton<GroupRepository>(
      () => FirestoreGroupRepository(getIt(), getIt()),
    )
    ..registerLazySingleton<GroupAccessRepository>(
      () => RealtimeGroupAccessRepository(getIt(), getIt()),
    )
    ..registerLazySingleton<EnsureGroupAccessUseCase>(
      () => EnsureGroupAccessUseCase(getIt(), getIt()),
    )
    ..registerLazySingleton<JoinCode>(() => JoinCode())
    ..registerLazySingleton<CreateGroupUseCase>(
      () => CreateGroupUseCase(getIt(), getIt()),
    )
    ..registerLazySingleton<JoinGroupUseCase>(() => JoinGroupUseCase(getIt()))
    ..registerLazySingleton<FindGroupUseCase>(() => FindGroupUseCase(getIt()))
    ..registerLazySingleton<GetGroupUseCase>(() => GetGroupUseCase(getIt()))
    ..registerLazySingleton<WatchGroupMembersUseCase>(
      () => WatchGroupMembersUseCase(getIt()),
    )
    ..registerFactory<ProfileBloc>(() => ProfileBloc(getIt()))
    ..registerLazySingleton<LeaveGroupUseCase>(
      () => LeaveGroupUseCase(getIt(), getIt()),
    )
    ..registerLazySingleton<RemoveMemberUseCase>(
      () => RemoveMemberUseCase(getIt(), getIt()),
    )
    ..registerLazySingleton<WatchMembershipUseCase>(
      () => WatchMembershipUseCase(getIt()),
    )
    ..registerFactory<MemberActionBloc>(
      () => MemberActionBloc(getIt(), getIt()),
    )
    ..registerFactory<MembershipBloc>(
      () => MembershipBloc(getIt(), getIt(), getIt(), getIt()),
    )
    ..registerFactory<GroupBloc>(() => GroupBloc(getIt(), getIt(), getIt()))
    ..registerFactory<GroupFormBloc>(
      () => GroupFormBloc(getIt(), getIt(), getIt(), getIt(), getIt(), getIt()),
    );
}

void _registerSplash() {
  getIt.registerFactory<SplashBloc>(() => SplashBloc(getIt(), getIt()));
}

void _registerChecklist() {
  getIt
    ..registerLazySingleton<TaskRepository>(
      () => FirestoreTaskRepository(getIt(), getIt()),
    )
    ..registerLazySingleton<WatchTasksUseCase>(() => WatchTasksUseCase(getIt()))
    ..registerLazySingleton<CreateTaskUseCase>(() => CreateTaskUseCase(getIt()))
    ..registerLazySingleton<UpdateTaskUseCase>(() => UpdateTaskUseCase(getIt()))
    ..registerLazySingleton<DeleteTaskUseCase>(() => DeleteTaskUseCase(getIt()))
    ..registerLazySingleton<SetTaskDoneUseCase>(
      () => SetTaskDoneUseCase(getIt()),
    )
    ..registerFactory<MyTasksBloc>(() => MyTasksBloc(getIt(), getIt(), getIt()))
    ..registerFactory<TaskListBloc>(
      () => TaskListBloc(getIt(), getIt(), getIt()),
    )
    // The task being edited is given when the form is opened.
    ..registerFactoryParam<TaskFormBloc, Task?, void>(
      (task, _) =>
          TaskFormBloc(getIt(), getIt(), getIt(), getIt(), editingTask: task),
    );
}

void _registerLanguage() {
  getIt
    ..registerLazySingleton<LanguageRepository>(
      SharedPreferencesLanguageRepository.new,
    )
    ..registerFactory<LanguageBloc>(() => LanguageBloc(getIt()));
}
