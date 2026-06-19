// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dependency_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Overridden in [bootstrapRiverpodContainer] after [SharedPreferences.getInstance].

@ProviderFor(sharedPreferences)
final sharedPreferencesProvider = SharedPreferencesProvider._();

/// Overridden in [bootstrapRiverpodContainer] after [SharedPreferences.getInstance].

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          SharedPreferences,
          SharedPreferences,
          SharedPreferences
        >
    with $Provider<SharedPreferences> {
  /// Overridden in [bootstrapRiverpodContainer] after [SharedPreferences.getInstance].
  SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $ProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferences create(Ref ref) {
    return sharedPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferences>(value),
    );
  }
}

String _$sharedPreferencesHash() => r'08f1b9566fc0a7915ef2bcd0e258b05ff0145091';

@ProviderFor(localStorage)
final localStorageProvider = LocalStorageProvider._();

final class LocalStorageProvider
    extends $FunctionalProvider<LocalStorage, LocalStorage, LocalStorage>
    with $Provider<LocalStorage> {
  LocalStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localStorageHash();

  @$internal
  @override
  $ProviderElement<LocalStorage> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LocalStorage create(Ref ref) {
    return localStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocalStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocalStorage>(value),
    );
  }
}

String _$localStorageHash() => r'47efda4db25f3100e96620b458ebce0f93947f15';

@ProviderFor(secureStorage)
final secureStorageProvider = SecureStorageProvider._();

final class SecureStorageProvider
    extends $FunctionalProvider<SecureStorage, SecureStorage, SecureStorage>
    with $Provider<SecureStorage> {
  SecureStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'secureStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$secureStorageHash();

  @$internal
  @override
  $ProviderElement<SecureStorage> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SecureStorage create(Ref ref) {
    return secureStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SecureStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SecureStorage>(value),
    );
  }
}

String _$secureStorageHash() => r'acecaca7ec71a801df3a2f4156722c06277eca5c';

@ProviderFor(connectivity)
final connectivityProvider = ConnectivityProvider._();

final class ConnectivityProvider
    extends $FunctionalProvider<Connectivity, Connectivity, Connectivity>
    with $Provider<Connectivity> {
  ConnectivityProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectivityProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectivityHash();

  @$internal
  @override
  $ProviderElement<Connectivity> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Connectivity create(Ref ref) {
    return connectivity(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Connectivity value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Connectivity>(value),
    );
  }
}

String _$connectivityHash() => r'e66720f09edf1a8b09e450e1eaedd51da9443f0e';

@ProviderFor(networkInfo)
final networkInfoProvider = NetworkInfoProvider._();

final class NetworkInfoProvider
    extends $FunctionalProvider<NetworkInfo, NetworkInfo, NetworkInfo>
    with $Provider<NetworkInfo> {
  NetworkInfoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'networkInfoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$networkInfoHash();

  @$internal
  @override
  $ProviderElement<NetworkInfo> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NetworkInfo create(Ref ref) {
    return networkInfo(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetworkInfo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetworkInfo>(value),
    );
  }
}

String _$networkInfoHash() => r'968de3dc3d96af3c6d57dba2623bf5a7a62eb74a';

@ProviderFor(deviceIdService)
final deviceIdServiceProvider = DeviceIdServiceProvider._();

final class DeviceIdServiceProvider
    extends
        $FunctionalProvider<DeviceIdService, DeviceIdService, DeviceIdService>
    with $Provider<DeviceIdService> {
  DeviceIdServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceIdServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceIdServiceHash();

  @$internal
  @override
  $ProviderElement<DeviceIdService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DeviceIdService create(Ref ref) {
    return deviceIdService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeviceIdService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeviceIdService>(value),
    );
  }
}

String _$deviceIdServiceHash() => r'f0fe3ca0474323343ca7e83c43df712bb24176d1';

@ProviderFor(tokenRefreshService)
final tokenRefreshServiceProvider = TokenRefreshServiceProvider._();

final class TokenRefreshServiceProvider
    extends
        $FunctionalProvider<
          TokenRefreshService,
          TokenRefreshService,
          TokenRefreshService
        >
    with $Provider<TokenRefreshService> {
  TokenRefreshServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tokenRefreshServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tokenRefreshServiceHash();

  @$internal
  @override
  $ProviderElement<TokenRefreshService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TokenRefreshService create(Ref ref) {
    return tokenRefreshService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TokenRefreshService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TokenRefreshService>(value),
    );
  }
}

String _$tokenRefreshServiceHash() =>
    r'c5177b4d5e17830881b75862081b5068ea18c110';

@ProviderFor(authLocalDataSource)
final authLocalDataSourceProvider = AuthLocalDataSourceProvider._();

final class AuthLocalDataSourceProvider
    extends
        $FunctionalProvider<
          AuthLocalDataSource,
          AuthLocalDataSource,
          AuthLocalDataSource
        >
    with $Provider<AuthLocalDataSource> {
  AuthLocalDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authLocalDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authLocalDataSourceHash();

  @$internal
  @override
  $ProviderElement<AuthLocalDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuthLocalDataSource create(Ref ref) {
    return authLocalDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthLocalDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthLocalDataSource>(value),
    );
  }
}

String _$authLocalDataSourceHash() =>
    r'7ee5559868bb3f827ff542e1efa5447cf24b7ef3';

@ProviderFor(deviceIdInterceptor)
final deviceIdInterceptorProvider = DeviceIdInterceptorProvider._();

final class DeviceIdInterceptorProvider
    extends
        $FunctionalProvider<
          DeviceIdInterceptor,
          DeviceIdInterceptor,
          DeviceIdInterceptor
        >
    with $Provider<DeviceIdInterceptor> {
  DeviceIdInterceptorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceIdInterceptorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceIdInterceptorHash();

  @$internal
  @override
  $ProviderElement<DeviceIdInterceptor> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DeviceIdInterceptor create(Ref ref) {
    return deviceIdInterceptor(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeviceIdInterceptor value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeviceIdInterceptor>(value),
    );
  }
}

String _$deviceIdInterceptorHash() =>
    r'4231621f5449d4585d80b2f19eab474da5f848af';

@ProviderFor(authInterceptor)
final authInterceptorProvider = AuthInterceptorProvider._();

final class AuthInterceptorProvider
    extends
        $FunctionalProvider<AuthInterceptor, AuthInterceptor, AuthInterceptor>
    with $Provider<AuthInterceptor> {
  AuthInterceptorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authInterceptorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authInterceptorHash();

  @$internal
  @override
  $ProviderElement<AuthInterceptor> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthInterceptor create(Ref ref) {
    return authInterceptor(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthInterceptor value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthInterceptor>(value),
    );
  }
}

String _$authInterceptorHash() => r'809c5153136d005ff14bf54afff6921c84e51083';

@ProviderFor(AuthNotifier)
final authNotifierProvider = AuthNotifierProvider._();

final class AuthNotifierProvider
    extends $NotifierProvider<AuthNotifier, AuthState> {
  AuthNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authNotifierHash();

  @$internal
  @override
  AuthNotifier create() => AuthNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthState>(value),
    );
  }
}

String _$authNotifierHash() => r'7697d6c2afd8014a635a29c67f5021ccf821e51d';

abstract class _$AuthNotifier extends $Notifier<AuthState> {
  AuthState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AuthState, AuthState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AuthState, AuthState>,
              AuthState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(errorInterceptor)
final errorInterceptorProvider = ErrorInterceptorProvider._();

final class ErrorInterceptorProvider
    extends
        $FunctionalProvider<
          ErrorInterceptor,
          ErrorInterceptor,
          ErrorInterceptor
        >
    with $Provider<ErrorInterceptor> {
  ErrorInterceptorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'errorInterceptorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$errorInterceptorHash();

  @$internal
  @override
  $ProviderElement<ErrorInterceptor> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ErrorInterceptor create(Ref ref) {
    return errorInterceptor(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ErrorInterceptor value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ErrorInterceptor>(value),
    );
  }
}

String _$errorInterceptorHash() => r'6b4c45c2984dc6b9f5c181646759303e179af728';

@ProviderFor(apiClient)
final apiClientProvider = ApiClientProvider._();

final class ApiClientProvider
    extends $FunctionalProvider<ApiClient, ApiClient, ApiClient>
    with $Provider<ApiClient> {
  ApiClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'apiClientProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$apiClientHash();

  @$internal
  @override
  $ProviderElement<ApiClient> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ApiClient create(Ref ref) {
    return apiClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ApiClient value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ApiClient>(value),
    );
  }
}

String _$apiClientHash() => r'38aa1cf59ebf6e9e83c40551af917f34a2d1601d';

@ProviderFor(adRuntimeConfig)
final adRuntimeConfigProvider = AdRuntimeConfigProvider._();

final class AdRuntimeConfigProvider
    extends
        $FunctionalProvider<AdRuntimeConfig, AdRuntimeConfig, AdRuntimeConfig>
    with $Provider<AdRuntimeConfig> {
  AdRuntimeConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'adRuntimeConfigProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$adRuntimeConfigHash();

  @$internal
  @override
  $ProviderElement<AdRuntimeConfig> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AdRuntimeConfig create(Ref ref) {
    return adRuntimeConfig(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AdRuntimeConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AdRuntimeConfig>(value),
    );
  }
}

String _$adRuntimeConfigHash() => r'b7933565e62da0b30fdca3d57c6986f37b08afff';

@ProviderFor(authRemoteDataSource)
final authRemoteDataSourceProvider = AuthRemoteDataSourceProvider._();

final class AuthRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          AuthRemoteDataSource,
          AuthRemoteDataSource,
          AuthRemoteDataSource
        >
    with $Provider<AuthRemoteDataSource> {
  AuthRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRemoteDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<AuthRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuthRemoteDataSource create(Ref ref) {
    return authRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRemoteDataSource>(value),
    );
  }
}

String _$authRemoteDataSourceHash() =>
    r'5602d32e070daf2dd78ddf261937164c63b60b6b';

@ProviderFor(authRepository)
final authRepositoryProvider = AuthRepositoryProvider._();

final class AuthRepositoryProvider
    extends $FunctionalProvider<AuthRepository, AuthRepository, AuthRepository>
    with $Provider<AuthRepository> {
  AuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authRepositoryHash();

  @$internal
  @override
  $ProviderElement<AuthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthRepository create(Ref ref) {
    return authRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRepository>(value),
    );
  }
}

String _$authRepositoryHash() => r'4af6629776188ed40f02085bd1f108cace38aa91';

@ProviderFor(loginUseCase)
final loginUseCaseProvider = LoginUseCaseProvider._();

final class LoginUseCaseProvider
    extends $FunctionalProvider<LoginUseCase, LoginUseCase, LoginUseCase>
    with $Provider<LoginUseCase> {
  LoginUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginUseCaseHash();

  @$internal
  @override
  $ProviderElement<LoginUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LoginUseCase create(Ref ref) {
    return loginUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LoginUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LoginUseCase>(value),
    );
  }
}

String _$loginUseCaseHash() => r'24ad3f2ba64f0eabe574926ed647b61cd5651291';

@ProviderFor(registerUseCase)
final registerUseCaseProvider = RegisterUseCaseProvider._();

final class RegisterUseCaseProvider
    extends
        $FunctionalProvider<RegisterUseCase, RegisterUseCase, RegisterUseCase>
    with $Provider<RegisterUseCase> {
  RegisterUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registerUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registerUseCaseHash();

  @$internal
  @override
  $ProviderElement<RegisterUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  RegisterUseCase create(Ref ref) {
    return registerUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RegisterUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RegisterUseCase>(value),
    );
  }
}

String _$registerUseCaseHash() => r'6701190a7912dee5f1d2da08527815d3303f1804';

@ProviderFor(logoutUseCase)
final logoutUseCaseProvider = LogoutUseCaseProvider._();

final class LogoutUseCaseProvider
    extends $FunctionalProvider<LogoutUseCase, LogoutUseCase, LogoutUseCase>
    with $Provider<LogoutUseCase> {
  LogoutUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logoutUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logoutUseCaseHash();

  @$internal
  @override
  $ProviderElement<LogoutUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LogoutUseCase create(Ref ref) {
    return logoutUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LogoutUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LogoutUseCase>(value),
    );
  }
}

String _$logoutUseCaseHash() => r'9caaf0cb8d2a39bd5b99e8fae9e36c716e1fd83a';

@ProviderFor(categoryRemoteDataSource)
final categoryRemoteDataSourceProvider = CategoryRemoteDataSourceProvider._();

final class CategoryRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          CategoryRemoteDataSource,
          CategoryRemoteDataSource,
          CategoryRemoteDataSource
        >
    with $Provider<CategoryRemoteDataSource> {
  CategoryRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categoryRemoteDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categoryRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<CategoryRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CategoryRemoteDataSource create(Ref ref) {
    return categoryRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CategoryRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CategoryRemoteDataSource>(value),
    );
  }
}

String _$categoryRemoteDataSourceHash() =>
    r'7687ad2efa13758b76cccca35ce22a3942655b8d';

@ProviderFor(categoryRepository)
final categoryRepositoryProvider = CategoryRepositoryProvider._();

final class CategoryRepositoryProvider
    extends
        $FunctionalProvider<
          CategoryRepository,
          CategoryRepository,
          CategoryRepository
        >
    with $Provider<CategoryRepository> {
  CategoryRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categoryRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categoryRepositoryHash();

  @$internal
  @override
  $ProviderElement<CategoryRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CategoryRepository create(Ref ref) {
    return categoryRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CategoryRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CategoryRepository>(value),
    );
  }
}

String _$categoryRepositoryHash() =>
    r'88cbdc231987e3502962abeb5d0e98e5ea4d7577';

@ProviderFor(getCategoriesUseCase)
final getCategoriesUseCaseProvider = GetCategoriesUseCaseProvider._();

final class GetCategoriesUseCaseProvider
    extends
        $FunctionalProvider<
          GetCategoriesUseCase,
          GetCategoriesUseCase,
          GetCategoriesUseCase
        >
    with $Provider<GetCategoriesUseCase> {
  GetCategoriesUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getCategoriesUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getCategoriesUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetCategoriesUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetCategoriesUseCase create(Ref ref) {
    return getCategoriesUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetCategoriesUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetCategoriesUseCase>(value),
    );
  }
}

String _$getCategoriesUseCaseHash() =>
    r'cd1d7e6785c639fc609149e3ec9ca7b81eafa163';

@ProviderFor(analyticsService)
final analyticsServiceProvider = AnalyticsServiceProvider._();

final class AnalyticsServiceProvider
    extends
        $FunctionalProvider<
          AnalyticsService,
          AnalyticsService,
          AnalyticsService
        >
    with $Provider<AnalyticsService> {
  AnalyticsServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'analyticsServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$analyticsServiceHash();

  @$internal
  @override
  $ProviderElement<AnalyticsService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AnalyticsService create(Ref ref) {
    return analyticsService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AnalyticsService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AnalyticsService>(value),
    );
  }
}

String _$analyticsServiceHash() => r'd1074ffec1d964d4bc633a7d991845ad2312913a';

@ProviderFor(appRatingService)
final appRatingServiceProvider = AppRatingServiceProvider._();

final class AppRatingServiceProvider
    extends
        $FunctionalProvider<
          AppRatingService,
          AppRatingService,
          AppRatingService
        >
    with $Provider<AppRatingService> {
  AppRatingServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appRatingServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appRatingServiceHash();

  @$internal
  @override
  $ProviderElement<AppRatingService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AppRatingService create(Ref ref) {
    return appRatingService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppRatingService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppRatingService>(value),
    );
  }
}

String _$appRatingServiceHash() => r'2ecc857baccfa883fcf894c3646b4ab340e59afc';

@ProviderFor(rewardedAdService)
final rewardedAdServiceProvider = RewardedAdServiceProvider._();

final class RewardedAdServiceProvider
    extends
        $FunctionalProvider<
          RewardedAdService,
          RewardedAdService,
          RewardedAdService
        >
    with $Provider<RewardedAdService> {
  RewardedAdServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rewardedAdServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rewardedAdServiceHash();

  @$internal
  @override
  $ProviderElement<RewardedAdService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  RewardedAdService create(Ref ref) {
    return rewardedAdService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RewardedAdService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RewardedAdService>(value),
    );
  }
}

String _$rewardedAdServiceHash() => r'8ae14b903285a0d95b94f550ce0a1d3f11d6d074';

@ProviderFor(interstitialAdService)
final interstitialAdServiceProvider = InterstitialAdServiceProvider._();

final class InterstitialAdServiceProvider
    extends
        $FunctionalProvider<
          InterstitialAdService,
          InterstitialAdService,
          InterstitialAdService
        >
    with $Provider<InterstitialAdService> {
  InterstitialAdServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'interstitialAdServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$interstitialAdServiceHash();

  @$internal
  @override
  $ProviderElement<InterstitialAdService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  InterstitialAdService create(Ref ref) {
    return interstitialAdService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(InterstitialAdService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<InterstitialAdService>(value),
    );
  }
}

String _$interstitialAdServiceHash() =>
    r'eb741ab61bee6f4a80a0b9fc02744d6d6e4327c2';

@ProviderFor(dailyReminderService)
final dailyReminderServiceProvider = DailyReminderServiceProvider._();

final class DailyReminderServiceProvider
    extends
        $FunctionalProvider<
          DailyReminderService,
          DailyReminderService,
          DailyReminderService
        >
    with $Provider<DailyReminderService> {
  DailyReminderServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'dailyReminderServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$dailyReminderServiceHash();

  @$internal
  @override
  $ProviderElement<DailyReminderService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DailyReminderService create(Ref ref) {
    return dailyReminderService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DailyReminderService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DailyReminderService>(value),
    );
  }
}

String _$dailyReminderServiceHash() =>
    r'a5923d6421a54d9087fb5670e35121bf5e39c023';

@ProviderFor(pushTokenSyncService)
final pushTokenSyncServiceProvider = PushTokenSyncServiceProvider._();

final class PushTokenSyncServiceProvider
    extends
        $FunctionalProvider<
          PushTokenSyncService,
          PushTokenSyncService,
          PushTokenSyncService
        >
    with $Provider<PushTokenSyncService> {
  PushTokenSyncServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pushTokenSyncServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pushTokenSyncServiceHash();

  @$internal
  @override
  $ProviderElement<PushTokenSyncService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  PushTokenSyncService create(Ref ref) {
    return pushTokenSyncService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PushTokenSyncService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PushTokenSyncService>(value),
    );
  }
}

String _$pushTokenSyncServiceHash() =>
    r'c4240084415abf96d4e33ce946e144ec677f2160';

@ProviderFor(quizRemoteDataSource)
final quizRemoteDataSourceProvider = QuizRemoteDataSourceProvider._();

final class QuizRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          QuizRemoteDataSource,
          QuizRemoteDataSource,
          QuizRemoteDataSource
        >
    with $Provider<QuizRemoteDataSource> {
  QuizRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quizRemoteDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quizRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<QuizRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  QuizRemoteDataSource create(Ref ref) {
    return quizRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QuizRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QuizRemoteDataSource>(value),
    );
  }
}

String _$quizRemoteDataSourceHash() =>
    r'977b441578ef8712808d2f0ffe246258ce67df5c';

@ProviderFor(quizRepository)
final quizRepositoryProvider = QuizRepositoryProvider._();

final class QuizRepositoryProvider
    extends $FunctionalProvider<QuizRepository, QuizRepository, QuizRepository>
    with $Provider<QuizRepository> {
  QuizRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'quizRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$quizRepositoryHash();

  @$internal
  @override
  $ProviderElement<QuizRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  QuizRepository create(Ref ref) {
    return quizRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QuizRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QuizRepository>(value),
    );
  }
}

String _$quizRepositoryHash() => r'12a48688f42163f163c1c7646c29232a425a9bd0';

@ProviderFor(getQuestionsUseCase)
final getQuestionsUseCaseProvider = GetQuestionsUseCaseProvider._();

final class GetQuestionsUseCaseProvider
    extends
        $FunctionalProvider<
          GetQuestionsUseCase,
          GetQuestionsUseCase,
          GetQuestionsUseCase
        >
    with $Provider<GetQuestionsUseCase> {
  GetQuestionsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getQuestionsUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getQuestionsUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetQuestionsUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetQuestionsUseCase create(Ref ref) {
    return getQuestionsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetQuestionsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetQuestionsUseCase>(value),
    );
  }
}

String _$getQuestionsUseCaseHash() =>
    r'5d497496726a1eb128f3c7377f22f0681ed1e821';

@ProviderFor(getDailyChallengeUseCase)
final getDailyChallengeUseCaseProvider = GetDailyChallengeUseCaseProvider._();

final class GetDailyChallengeUseCaseProvider
    extends
        $FunctionalProvider<
          GetDailyChallengeUseCase,
          GetDailyChallengeUseCase,
          GetDailyChallengeUseCase
        >
    with $Provider<GetDailyChallengeUseCase> {
  GetDailyChallengeUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getDailyChallengeUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getDailyChallengeUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetDailyChallengeUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetDailyChallengeUseCase create(Ref ref) {
    return getDailyChallengeUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetDailyChallengeUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetDailyChallengeUseCase>(value),
    );
  }
}

String _$getDailyChallengeUseCaseHash() =>
    r'9df6e0cd36495b51e21ed5f5b04b025e92ca4f90';

@ProviderFor(submitScoreUseCase)
final submitScoreUseCaseProvider = SubmitScoreUseCaseProvider._();

final class SubmitScoreUseCaseProvider
    extends
        $FunctionalProvider<
          SubmitScoreUseCase,
          SubmitScoreUseCase,
          SubmitScoreUseCase
        >
    with $Provider<SubmitScoreUseCase> {
  SubmitScoreUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'submitScoreUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$submitScoreUseCaseHash();

  @$internal
  @override
  $ProviderElement<SubmitScoreUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SubmitScoreUseCase create(Ref ref) {
    return submitScoreUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SubmitScoreUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SubmitScoreUseCase>(value),
    );
  }
}

String _$submitScoreUseCaseHash() =>
    r'28977fbf779c2f83a9b6e20ad0da16173c0496be';

@ProviderFor(getCategoryStatsUseCase)
final getCategoryStatsUseCaseProvider = GetCategoryStatsUseCaseProvider._();

final class GetCategoryStatsUseCaseProvider
    extends
        $FunctionalProvider<
          GetCategoryStatsUseCase,
          GetCategoryStatsUseCase,
          GetCategoryStatsUseCase
        >
    with $Provider<GetCategoryStatsUseCase> {
  GetCategoryStatsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getCategoryStatsUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getCategoryStatsUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetCategoryStatsUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetCategoryStatsUseCase create(Ref ref) {
    return getCategoryStatsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetCategoryStatsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetCategoryStatsUseCase>(value),
    );
  }
}

String _$getCategoryStatsUseCaseHash() =>
    r'39aa4864fbf2020da043a66e034f51c27096bd50';

@ProviderFor(getQuizHistoryUseCase)
final getQuizHistoryUseCaseProvider = GetQuizHistoryUseCaseProvider._();

final class GetQuizHistoryUseCaseProvider
    extends
        $FunctionalProvider<
          GetQuizHistoryUseCase,
          GetQuizHistoryUseCase,
          GetQuizHistoryUseCase
        >
    with $Provider<GetQuizHistoryUseCase> {
  GetQuizHistoryUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getQuizHistoryUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getQuizHistoryUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetQuizHistoryUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetQuizHistoryUseCase create(Ref ref) {
    return getQuizHistoryUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetQuizHistoryUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetQuizHistoryUseCase>(value),
    );
  }
}

String _$getQuizHistoryUseCaseHash() =>
    r'2c2c925fd901486d7706612c86fcc737d8a47e6a';

@ProviderFor(leaderboardRemoteDataSource)
final leaderboardRemoteDataSourceProvider =
    LeaderboardRemoteDataSourceProvider._();

final class LeaderboardRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          LeaderboardRemoteDataSource,
          LeaderboardRemoteDataSource,
          LeaderboardRemoteDataSource
        >
    with $Provider<LeaderboardRemoteDataSource> {
  LeaderboardRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'leaderboardRemoteDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$leaderboardRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<LeaderboardRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LeaderboardRemoteDataSource create(Ref ref) {
    return leaderboardRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LeaderboardRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LeaderboardRemoteDataSource>(value),
    );
  }
}

String _$leaderboardRemoteDataSourceHash() =>
    r'4bb3dca8600a30af3191da0dc813d93b18148350';

@ProviderFor(leaderboardRepository)
final leaderboardRepositoryProvider = LeaderboardRepositoryProvider._();

final class LeaderboardRepositoryProvider
    extends
        $FunctionalProvider<
          LeaderboardRepository,
          LeaderboardRepository,
          LeaderboardRepository
        >
    with $Provider<LeaderboardRepository> {
  LeaderboardRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'leaderboardRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$leaderboardRepositoryHash();

  @$internal
  @override
  $ProviderElement<LeaderboardRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LeaderboardRepository create(Ref ref) {
    return leaderboardRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LeaderboardRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LeaderboardRepository>(value),
    );
  }
}

String _$leaderboardRepositoryHash() =>
    r'06ffa1cfb54de65b7469585b748f03eb22be314f';

@ProviderFor(getLeaderboardUseCase)
final getLeaderboardUseCaseProvider = GetLeaderboardUseCaseProvider._();

final class GetLeaderboardUseCaseProvider
    extends
        $FunctionalProvider<
          GetLeaderboardUseCase,
          GetLeaderboardUseCase,
          GetLeaderboardUseCase
        >
    with $Provider<GetLeaderboardUseCase> {
  GetLeaderboardUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getLeaderboardUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getLeaderboardUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetLeaderboardUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetLeaderboardUseCase create(Ref ref) {
    return getLeaderboardUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetLeaderboardUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetLeaderboardUseCase>(value),
    );
  }
}

String _$getLeaderboardUseCaseHash() =>
    r'fa8ce0f2835b76ed13ecd306c911fa391a31f94b';

@ProviderFor(getMyRankUseCase)
final getMyRankUseCaseProvider = GetMyRankUseCaseProvider._();

final class GetMyRankUseCaseProvider
    extends
        $FunctionalProvider<
          GetMyRankUseCase,
          GetMyRankUseCase,
          GetMyRankUseCase
        >
    with $Provider<GetMyRankUseCase> {
  GetMyRankUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getMyRankUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getMyRankUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetMyRankUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetMyRankUseCase create(Ref ref) {
    return getMyRankUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetMyRankUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetMyRankUseCase>(value),
    );
  }
}

String _$getMyRankUseCaseHash() => r'8c3fe907127ca844ee41f8ae83d2b2666a28cd6e';

@ProviderFor(profileRemoteDataSource)
final profileRemoteDataSourceProvider = ProfileRemoteDataSourceProvider._();

final class ProfileRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          ProfileRemoteDataSource,
          ProfileRemoteDataSource,
          ProfileRemoteDataSource
        >
    with $Provider<ProfileRemoteDataSource> {
  ProfileRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileRemoteDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<ProfileRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProfileRemoteDataSource create(Ref ref) {
    return profileRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProfileRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProfileRemoteDataSource>(value),
    );
  }
}

String _$profileRemoteDataSourceHash() =>
    r'0954872d90c6b5e7c2cc2ffa1d9c6fc5774a589a';

@ProviderFor(searchRemoteDataSource)
final searchRemoteDataSourceProvider = SearchRemoteDataSourceProvider._();

final class SearchRemoteDataSourceProvider
    extends
        $FunctionalProvider<
          SearchRemoteDataSource,
          SearchRemoteDataSource,
          SearchRemoteDataSource
        >
    with $Provider<SearchRemoteDataSource> {
  SearchRemoteDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'searchRemoteDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$searchRemoteDataSourceHash();

  @$internal
  @override
  $ProviderElement<SearchRemoteDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SearchRemoteDataSource create(Ref ref) {
    return searchRemoteDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SearchRemoteDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SearchRemoteDataSource>(value),
    );
  }
}

String _$searchRemoteDataSourceHash() =>
    r'2b21a91afd1297d1b656a0690ffca0f6b34a0533';

@ProviderFor(profileRepository)
final profileRepositoryProvider = ProfileRepositoryProvider._();

final class ProfileRepositoryProvider
    extends
        $FunctionalProvider<
          ProfileRepository,
          ProfileRepository,
          ProfileRepository
        >
    with $Provider<ProfileRepository> {
  ProfileRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileRepositoryHash();

  @$internal
  @override
  $ProviderElement<ProfileRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ProfileRepository create(Ref ref) {
    return profileRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProfileRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProfileRepository>(value),
    );
  }
}

String _$profileRepositoryHash() => r'17bdafc04020b97cc3bd1fb88151b92b05f8aa70';

@ProviderFor(getProfileUseCase)
final getProfileUseCaseProvider = GetProfileUseCaseProvider._();

final class GetProfileUseCaseProvider
    extends
        $FunctionalProvider<
          GetProfileUseCase,
          GetProfileUseCase,
          GetProfileUseCase
        >
    with $Provider<GetProfileUseCase> {
  GetProfileUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getProfileUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getProfileUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetProfileUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetProfileUseCase create(Ref ref) {
    return getProfileUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetProfileUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetProfileUseCase>(value),
    );
  }
}

String _$getProfileUseCaseHash() => r'35565ed414f612dfcac040b50724d5c54766388d';

@ProviderFor(getAchievementsUseCase)
final getAchievementsUseCaseProvider = GetAchievementsUseCaseProvider._();

final class GetAchievementsUseCaseProvider
    extends
        $FunctionalProvider<
          GetAchievementsUseCase,
          GetAchievementsUseCase,
          GetAchievementsUseCase
        >
    with $Provider<GetAchievementsUseCase> {
  GetAchievementsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getAchievementsUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getAchievementsUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetAchievementsUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetAchievementsUseCase create(Ref ref) {
    return getAchievementsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetAchievementsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetAchievementsUseCase>(value),
    );
  }
}

String _$getAchievementsUseCaseHash() =>
    r'83d556f81f8ae27fe138da7f182dca883be9cf7e';

@ProviderFor(updateProfileNameUseCase)
final updateProfileNameUseCaseProvider = UpdateProfileNameUseCaseProvider._();

final class UpdateProfileNameUseCaseProvider
    extends
        $FunctionalProvider<
          UpdateProfileNameUseCase,
          UpdateProfileNameUseCase,
          UpdateProfileNameUseCase
        >
    with $Provider<UpdateProfileNameUseCase> {
  UpdateProfileNameUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateProfileNameUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateProfileNameUseCaseHash();

  @$internal
  @override
  $ProviderElement<UpdateProfileNameUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UpdateProfileNameUseCase create(Ref ref) {
    return updateProfileNameUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdateProfileNameUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdateProfileNameUseCase>(value),
    );
  }
}

String _$updateProfileNameUseCaseHash() =>
    r'e21833f4ae1b5e46dc07c2573df8271be2a7bee9';

@ProviderFor(updateProfileFieldsUseCase)
final updateProfileFieldsUseCaseProvider =
    UpdateProfileFieldsUseCaseProvider._();

final class UpdateProfileFieldsUseCaseProvider
    extends
        $FunctionalProvider<
          UpdateProfileFieldsUseCase,
          UpdateProfileFieldsUseCase,
          UpdateProfileFieldsUseCase
        >
    with $Provider<UpdateProfileFieldsUseCase> {
  UpdateProfileFieldsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateProfileFieldsUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateProfileFieldsUseCaseHash();

  @$internal
  @override
  $ProviderElement<UpdateProfileFieldsUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UpdateProfileFieldsUseCase create(Ref ref) {
    return updateProfileFieldsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdateProfileFieldsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdateProfileFieldsUseCase>(value),
    );
  }
}

String _$updateProfileFieldsUseCaseHash() =>
    r'43a1ce8d280e7d7a93e1a3ca3e0b488875c01f86';

@ProviderFor(uploadProfileAvatarUseCase)
final uploadProfileAvatarUseCaseProvider =
    UploadProfileAvatarUseCaseProvider._();

final class UploadProfileAvatarUseCaseProvider
    extends
        $FunctionalProvider<
          UploadProfileAvatarUseCase,
          UploadProfileAvatarUseCase,
          UploadProfileAvatarUseCase
        >
    with $Provider<UploadProfileAvatarUseCase> {
  UploadProfileAvatarUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'uploadProfileAvatarUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$uploadProfileAvatarUseCaseHash();

  @$internal
  @override
  $ProviderElement<UploadProfileAvatarUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UploadProfileAvatarUseCase create(Ref ref) {
    return uploadProfileAvatarUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UploadProfileAvatarUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UploadProfileAvatarUseCase>(value),
    );
  }
}

String _$uploadProfileAvatarUseCaseHash() =>
    r'9f5e104f6ec7d419f619fdc52cd28d78d0a451df';

@ProviderFor(claimDailyRewardUseCase)
final claimDailyRewardUseCaseProvider = ClaimDailyRewardUseCaseProvider._();

final class ClaimDailyRewardUseCaseProvider
    extends
        $FunctionalProvider<
          ClaimDailyRewardUseCase,
          ClaimDailyRewardUseCase,
          ClaimDailyRewardUseCase
        >
    with $Provider<ClaimDailyRewardUseCase> {
  ClaimDailyRewardUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'claimDailyRewardUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$claimDailyRewardUseCaseHash();

  @$internal
  @override
  $ProviderElement<ClaimDailyRewardUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ClaimDailyRewardUseCase create(Ref ref) {
    return claimDailyRewardUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ClaimDailyRewardUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ClaimDailyRewardUseCase>(value),
    );
  }
}

String _$claimDailyRewardUseCaseHash() =>
    r'c2bdc78512e3f9d39c8755c31233d74501872253';

@ProviderFor(googleAuthService)
final googleAuthServiceProvider = GoogleAuthServiceProvider._();

final class GoogleAuthServiceProvider
    extends
        $FunctionalProvider<
          GoogleAuthService,
          GoogleAuthService,
          GoogleAuthService
        >
    with $Provider<GoogleAuthService> {
  GoogleAuthServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'googleAuthServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$googleAuthServiceHash();

  @$internal
  @override
  $ProviderElement<GoogleAuthService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GoogleAuthService create(Ref ref) {
    return googleAuthService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GoogleAuthService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GoogleAuthService>(value),
    );
  }
}

String _$googleAuthServiceHash() => r'0845cb1bad7b4fb92c8e20ee9a568cc325593294';
