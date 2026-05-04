# DOR Starter Flutter Monorepo

![Total code coverage](https://github.com/DroidsOnRoids/flutter_starter/wiki/total_coverage.svg)


This is a monorepo containing the DOR Starter Flutter application and its modules.

## Project Structure

```
flutter_starter/
├── modules/
│   └── app/           # Main Flutter application
│       ├── lib/       # Application source code
│       ├── test/      # Application tests
│       └── ...
├── melos.yaml         # Melos configuration
└── pubspec.yaml       # Root package configuration
```

## Getting Started

1. Install Melos:
```sh
dart pub global activate melos
```

2. Bootstrap the project:
```sh
melos bootstrap
```

3. For detailed instructions on setting up and running the application, see the [app module README](modules/app/README.md).

## Development

- `melos bootstrap` - Install dependencies for all packages
- `melos clean` - Clean all packages
- `melos gen` - Generate files in all packages

## Modular architecture
This project follows a modular architecture pattern to ensure maintainability, scalability, and clear separation of concerns. The architecture is organized into several types of modules:

### App Module
The `app` module serves as the entry point to the application. It contains the main application setup, routing configuration, and orchestrates the integration of all other modules.

### Shared Modules
- **Core Module**: Contains common utilities, constants, and shared business logic that can be used across multiple modules.
- **Design System Module**: Houses reusable UI components, themes, and design tokens that maintain consistency throughout the application.

### Feature and Data Modules
The project is organized into two main categories of modules:

#### Feature Modules (f_*)
Feature modules contain the UI components, business logic, and user interactions for specific features. They should not import other feature modules to maintain loose coupling.

#### Data Modules (d_*)
Data modules handle data management, API calls, local storage, and data transformations. They can be imported by multiple feature modules when different features need access to the same data sources.

### Module Organization Guidelines
- **Small Features**: If a feature is small enough and doesn't require complex data management, it can be contained entirely within a single `f_` module without a separate data module.
- **Large Features**: For more complex features, separate the concerns by creating both `f_` and `d_` modules. The feature module handles UI and user interactions, while the data module manages data operations.
- **Cross-Module Data Access**: Multiple feature modules can import the same data module when they need to share data sources or operations.

When designing new modules, it's essential to consider the principles of **high cohesion** and **low coupling**. High cohesion means that the elements within a module should be closely related and work together to achieve a single, well-defined purpose. Low coupling means that modules should have minimal dependencies on each other, making the system more maintainable and easier to modify. When creating new modules, strive to group related functionality together while keeping dependencies between modules as loose as possible. This approach ensures that changes in one module have minimal impact on others, making the codebase more robust and easier to test.

More on good pracices of modular design [here](https://developer.android.com/topic/modularization/patterns)

### How to add a new module

> The following instructions describe how to manually create a module. It is recommended that you read through those instructions in order to learn the basic module structure, but when actually creating module, use the `tools/create_module.sh` script.

1. Create a new flutter module in the `modules` directory. Stick to the naming conventions described above.
2. Import the `core` module in your module's `pubspec.yaml`.
3. In `lib`:
  - Create `dependency_injection/dependejcy_injection.dart` containing:
  ```dart 
    import 'package:injectable/injectable.dart';

    @InjectableInit.microPackage()
    void configureDependencies() {}
  ```

  - If your module requires localizations - create `l10n/intl_en.arb` containing:
  ```dart
    {
        "@@locale": "en"
    }
  ```

  - If your module requires routing - create `routing/routes.dart` containing a `<module name>Routes` class with your route definitions and methods for building routes.

  - If your module provides any route guards or observers, put them in the `routing` folder.

  - Create `<module name>_module.dart` file containing an implementation of `ModuleManifest`. You need to provide a an Injectable micro module class getter, and optionally you can provide getters for:
    - route guards,
    - route observers,
    - localizations delegate.
  Don't override getters where you don't register any objects.

4. Register your module in the `app` module:
  - Add your module as a dependency to the `app` module.

  - Create instance of your module manifest in `AppModulesConfig`. **Order of registered modules matters!** If your module depends on another module, it should come after it in the config.

  - If applicable - add your routes to either to the `routes` list in `AppModulesConfig` or insied `getSubtree` in `AppRoutes`.

## Code style guidelines

### Routes

In our modular architecture, each module defines its own routing structure through a dedicated `<ModuleName>Routes` class. This class serves as the central point for managing all route definitions and route generation within that module.

#### Route Definition Structure

Each `<ModuleName>Routes` class contains:
- **Static route definitions**: `RouteDefinition` constants that define the path and name for each route
- **Static methods for route generation**: Methods that create and compose routes into a route tree
- **Route composition methods**: Methods that build complete route hierarchies for the module

### Navigation

Widgets should not directly navigate using `context.go()` or similar methods. Instead, widgets should expose a `NavigationCallback` parameter that gets propagated up the widget tree. This callback is then handled at the route builder level in a `GoRoute`, which must use named route navigation, or the callback can be exposed higher up the module tree to enable cross-module navigation. This approach ensures that navigation logic is centralized and modules remain loosely coupled, as widgets don't need to know about specific route implementations or other modules' routing structures.

Here's an example navigation setup, where we have an `app` module containing a landing page, a `f_content` module with some app content and a `f_legal` module with the terms and conditions page:
```dart
// app/routing/routes.dart
class AppRoutes {
  static const RouteDefinition landing = RouteDefinition(
    path: '/',
    name: 'landing',
  );

  static List<GoRoute> getRoutes() {
    return [
      GoRoute(
        path: landing.path,
        name: landing.name,
        builder: (BuildContext context, GoRouterState state) => LandingPage(
          onGoToTermsAndConditions: (BuildContext context) => context.goNamed(FLegalRoutes.termsAndConditions.name),
          onLoginSuccess: (BuildContext context) => context.goNamed(FContentRoutes.appContent.name),
        ),
      ),
      ...FContentRoutes.getSubtree(
        termsAndConditionsRouteBuilder: (RouteDefinition routeDefinition) => FLegalRoutes.getTermsAndConditionsRoute(routeDefinition),
        onLogout: (BuildContext context) => context.goNamed(landing.name),
      ),
      ...FLegalRoutes.getSubtree(),
    ];
  }
}

// f_content/routing/routes.dart
class FContentRoutes {
  static const RouteDefinition appContent = RouteDefinition(
    path: '/app-content',
    name: 'app-content',
  );

  static const RouteDefinition settings = RouteDefinition(
    path: '/settings',
    name: 'settings',
  );

  static List<GoRoute> getSubtree({
    required RouteBuilder termsAndConditionsRouteBuilder,
    required NavigationCallback onLogout,
  }) {
    return [
      GoRoute(
        path: appContent.path,
        name: appContent.name,
        builder: (BuildContext context, GoRouterState state) => AppContentPage(
          onGoToProfile: (BuildContext context) => context.goNamed(profile.name),
          onGoToSettings: (BuildContext context) => context.goNamed(settings.name),
          onLogout: onLogout,
        ),
      ),
      GoRoute(
        path: settings.path,
        name: settings.name,
        builder: (BuildContext context, GoRouterState state) => SettingsPage(
          onGoToTermsAndConditions: (BuildContext context) => context.goNamed(
            termsAndConditionsRouteBuilder(FLegalRoutes.termsAndConditions).name,
          ),
        ),
      ),
    ];
  }
}

// f_legal/routing/routes.dart
class FLegalRoutes {
  static const RouteDefinition termsAndConditions = RouteDefinition(
    path: '/terms-and-conditions',
    name: 'terms-and-conditions',
  );

  static List<GoRoute> getSubtree() =>[
    getTermsAndConditionsRoute(termsAndConditions),
  ];

  static GoRoute getTermsAndConditionsRoute(RouteDefinition routeDefinition) => GoRoute(
    path: routeDefinition.path,
    name: routeDefinition.name,
    builder: (BuildContext context, GoRouterState state) => const TermsAndConditionsPage(),
  );
}
```

### Strings

There are three main rules to adding strings to the `.arb` files:
1. Use snake_case for the keys.
2. Group the keys by the page/widget they are used in.
   - Do not reuse the same key across multiple pages/widgets. If you need to have the same string in multiple places, consider making a separate widget for that part of the UI.
   - Key groups should be separated by a single empty line.
   - Each group should have a unique prefix that's added to every key.
   - Try to keep using the same names for the same types of components (ie. "header" for the text on the AppBars, "button_label", "validation_message", etc.).

Example:
```arb
"login_page_header": "Login",
"login_page_username_input_label": "Username",
"login_page_password_input_label": "Password",
"login_page_submit_button_label": "Sign in",

"register_page_header": "Register",
"register_page_username_input_label": "Username",
"register_page_password_input_label": "Password",
"register_page_submit_button_label": "Register",

"error_snackbar_generic_message": "Something went wrong."
```

Each module should define its own strings class name in its `pubspec.yaml` file using the `flutter_intl` configuration. This ensures that each module has its own isolated set of strings and prevents conflicts between modules. Avoid importing or using strings from other modules to maintain proper separation of concerns and reduce coupling between modules.


### UseCases

Create UseCase classes only for situations where the UseCase call would do more than just call a single method from a repository/service. Otherwise it's okay to call repository/service methods directly from bloc/cubit.

Example:
```dart
@injectable
class LogoutUseCase {
  final AuthService _authService;
  final TokenStorageService _tokenStorageService;

  const LogoutUseCase(
    this._authService,
    this._tokenStorageService,
  );

  Future<Either<FirebaseError, void>> call() async {
    final Either<FirebaseError, void> result = await _authService.logout();
    return result.fold(
      Failure<FirebaseError, void>.new,
      (void success) async {
        await _tokenStorageService.deleteToken();
        return Success<FirebaseError, void>(success);
      },
    );
  }
}
```

### External dependency singletons

When adding external dependencies that require creating some singleton instance, use Injectable's modules feature to instantiate those objects.

Example:
```dart
@module
abstract class FirebaseAuthModule {
  @singleton
  FirebaseAuth get firebaseAuth => FirebaseAuth.instance;
}
```

### Mappers

Whenever you need to map DTOs to domain models or vice versa, use extensions to add mappers to the DTO/domain model classes.

Example:
```dart
class UserDto {
  final String id;
  final String username;
  final String role;
  
  UserDto(this.id, this.username, this.role);
}

class User {
  final String id;
  final String username;
  final UserRole role;
  
  User(this.id, this.username, this.role);
}

extension UserDtoMapper on UserDto {
  User toDomain() => User(
    id, 
    username, 
    UserRole.values.singleWhere((UserRole role) => role.name == this.role),
  );
}
```


### State Management

We use the `bloc` library for state management, but prefer to use `Cubit` in most cases. Use `Bloc` when the case gets more complicated and would benefit from stream transformations.

For state classes, there are three main endorsed design patterns:

#### 1. Sealed State Class with Subclasses

Use this pattern for simpler cases where there's clear separation between all states. Mostly used for single widget state management or very simple pages.

```dart
sealed class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

class LoginInitial extends LoginState {
  const LoginInitial();
}

class LoginLoading extends LoginState {
  const LoginLoading();
}

class LoginSuccess extends LoginState {
  final User user;
  
  const LoginSuccess(this.user);

  @override
  List<Object?> get props => [user];
}

class LoginError extends LoginState {
  final String message;
  
  const LoginError(this.message);

  @override
  List<Object?> get props => [message];
}

// Usage in Cubit
class LoginCubit extends DorCubit<LoginState> {
  LoginCubit() : super(const LoginInitial());

  Future<void> login(String email, String password) async {
    emit(const LoginLoading());
    final userResult = await authService.login(email, password);
    userResult.fold(
      (error) => emit(LoginError(error.message)),
      (user) => emit(LoginSuccess(user)),
    );
  }
}
```

#### 2. Single State Class with Nullable Properties

Use this pattern when you have a single state that can have different properties populated at different times.

```dart
class ProfileState extends Equatable {
  final User? user;
  final bool isLoading;
  final String? errorMessage;
  final List<Post>? posts;

  const ProfileState({
    this.user,
    this.isLoading = false,
    this.errorMessage,
    this.posts,
  });

  ProfileState copyWith({
    User? user,
    bool? isLoading,
    String? errorMessage,
    List<Post>? posts,
  }) =>
      ProfileState(
        user: user ?? this.user,
        isLoading: isLoading ?? this.isLoading,
        errorMessage: errorMessage ?? this.errorMessage,
        posts: posts ?? this.posts,
      );

  @override
  List<Object?> get props => [user, isLoading, errorMessage, posts];
}

// Usage in Cubit
class ProfileCubit extends DorCubit<ProfileState> {
  ProfileCubit() : super(const ProfileState());

  Future<void> loadProfile() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final userResult = await userService.getCurrentUser();
    userResult.fold(
      (userError) => emit(state.copyWith(
        isLoading: false,
        errorMessage: userError.message,
      )),
      (user) {
        final postsResult = await postService.getUserPosts(user.id);
        userResult.fold(
          (postsError) => emit(state.copyWith(
            isLoading: false,
            errorMessage: postsError.message,
          )),
          (posts) => emit(state.copyWith(
            isLoading: false,
            user: user,
            posts: posts,
          ))
        );
      }
    );
  }
}
```

#### 3. State Class with Explicit State Enum

Use this pattern when you want to combine the benefits of explicit states with the flexibility of nullable properties.

```dart
enum ProfileStatus {
  idle,
  loading,
  success,
  error,
}

class ProfileState extends Equatable {
  final ProfileStatus status;
  final User? user;
  final List<Post>? posts;
  final String? errorMessage;

  const ProfileState({
    this.status = ProfileStatus.idle,
    this.user,
    this.posts,
    this.errorMessage,
  });

  ProfileState copyWith({
    ProfileStatus? status,
    User? user,
    List<Post>? posts,
    String? errorMessage,
  }) =>
      ProfileState(
        status: status ?? this.status,
        user: user ?? this.user,
        posts: posts ?? this.posts,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => [status, user, posts, errorMessage];
}

// Usage in Cubit
class ProfileCubit extends DorCubit<ProfileState> {
  ProfileCubit() : super(const ProfileState());

  Future<void> loadProfile() async {
    emit(state.copyWith(status: ProfileStatus.loading, errorMessage: null));
    
    final userResult = await userService.getCurrentUser();
    userResult.fold(
      (userError) => emit(state.copyWith(
        status: ProfileStatus.error,
        errorMessage: userError.message,
      )),
      (user) {
        final postsResult = await postService.getUserPosts(user.id);
        userResult.fold(
          (postsError) => emit(state.copyWith(
            status: ProfileStatus.error,
            errorMessage: postsError.message,
          )),
          (posts) => emit(state.copyWith(
            status: ProfileStatus.success,
            user: user,
            posts: posts,
          ))
        );
      }
    );
  }
}
```

### Presentation Events

When you need to display UI elements like a Snackbar, dialog, or navigate to a new screen from a `Bloc`/`Cubit`, the `bloc_presentation` package provides a structured and efficient way to manage these interactions.

#### Usage

```dart
// Define events in a separate file e.g. register_presentation_event.dart
sealed class RegisterPresentationEvent {
  const RegisterPresentationEvent();
}

class RegisterSuccess with EquatableMixin implements RegisterPresentationEvent {
   const RegisterSuccess();

  @override
  List<Object?> get props => <Object?>[];
}

// Extend your Cubit with PresentationEventMixin
class RegisterCubit extends DorCubit<RegisterState> with BlocPresentationMixin<RegisterState, RegisterPresentationEvent> {
    RegisterCubit() : super(const RegisterState());
}

// Emit a presentation event in your Cubit
void register() {
  // Perform registration logic
  emitPresentation(const RegisterSuccess()); 
}

// Handle the event in the UI
@override
Widget build(BuildContext context) {
  final RegisterCubit cubit = useBloc<RegisterCubit>();
  final RegisterState state = useBlocBuilder(cubit);

  useOnStreamChange(
    cubit.presentation,
    onData: (RegisterPresentationEvent event) => _listener(cubit, event, context),
  );

  // Additional UI logic...
}

void _listener(RegisterCubit cubit, RegisterEvent event, BuildContext context) => switch (event) {
   RegisterSuccess() => handleSuccessRegister(),
};
```

#### Testing

You can validate that the presentation event is emitted correctly by using the following approach:

```dart
group('register', () {
  test('should emit RegisterSuccessEvent when registration is successful', () {
    // Arrange
    final RegisterCubit cubit = RegisterCubit();

    // Assert
    expect(cubit.presentation, emits(const RegisterSuccess()));
    // or
    expect(cubit.presentation, emits(isA<RegisterSuccess>()));

    // Act
    cubit.register();
  });
});
```

### Form validation

#### Using Formz

For form validation, we're using the `formz` package with our own custom abstraction layer on top of it. When you have a form to implement, it's recommended to create a separate cubit that will be responsible for handling that form's values and validation only. As an example, let's look at a simple account creation form.

First you need to prepare the FormzField classes you might need. Unless you're doing something unique, there probably already are existing classes you can use. In this case it will be `PasswordField` and `RequiredEmailField` from `/presentation/formz/fields`.

Add an instance of one of those FormzFields to your cubit's state and then create setter methods on the cubit, where you'll be creating a new, dirty instance of specific field after each change. FormzFields will automatically validate themselves on every change.

On the state class, add a FormzMixin and populate the `inputs` getter with all the FormzFields you're using.
```dart
@injectable
class RegisterFormCubit extends DorCubit<RegisterFormState> {
  RegisterFormCubit()
      : super(
          const RegisterFormState(
            passwordField: PasswordField.pure(),
            emailField: RequiredEmailField.pure(),
          ),
        );

  void changeEmail(String newEmail) {
    final RequiredEmailField emailField = RequiredEmailField.dirty(value: newEmail);
    emit(state.copyWith(emailField: emailField));
  }

  void changePassword(String newPassword) {
    final PasswordField passwordField = PasswordField.dirty(value: newPassword);
    emit(state.copyWith(passwordField: passwordField));
  }
}

class RegisterFormState extends Equatable with FormzMixin {
   final RequiredEmailField emailField;
   final PasswordField passwordField;

   const RegisterFormState({
      required this.emailField,
      required this.passwordField,
   });

   RegisterFormState copyWith({
      RequiredEmailField? emailField,
      PasswordField? passwordField,
   }) =>
           RegisterFormState(
              emailField: emailField ?? this.emailField,
              passwordField: passwordField ?? this.passwordField,
           );

   @override
   List<FormzInput<dynamic, ValidationError>> get inputs => <FormzInput<dynamic, ValidationError>>[
      emailField,
      passwordField,
   ];

   @override
   List<Object?> get props => <Object?>[
      ...inputs,
   ];
}
```

Then inside your form widget, add a `FormzTextField` for each of your form's fields. Don't add a `BlocBuilder` over the whole form unless you need it for something else - the `FormzTextField` will rebuild itself when the field's value changes.

Unless you're introducing custom validation errors, feel free to use the `Generic<FieldName>ErrorMessages` classes in the `validationMessages` parameter.

```dart
Column(
    children: <Widget>[
      FormzTextField<RegisterFormCubit, RegisterFormState>(
        label: context.strings.register_page_email_field_label,
        selector: (RegisterFormState state) => state.emailField,
        onChanged: cubit.changeEmail,
        validationMessages: const GenericEmailFieldErrorMessages(),
      ),
      FormzTextField<RegisterFormCubit, RegisterFormState>(
        label: context.strings.register_page_password_field_label,
        selector: (RegisterFormState state) => state.passwordField,
        onChanged: cubit.changePassword,
        validationMessages: const GenericPasswordFieldErrorMessages(),
      ),
      _SubmitButton(onRegister: onRegister),
    ],
),
```

#### Custom validations

To introduce a new type of field, you'll need to create a class representing that field, that extends `DorFormzField`. In that class, override the `validator` method and either return null, when the validation passes, or an instance of `ValidationError` when it fails. It is also required to create three factory constructors - `pure`, `dirty` and `withError`. If a field can be required or optional, it is advised to create an abstract class with the implementation of the `validate` method and then create two subclasses, representing the `required` and `optional` variants, with appropriate value set in the `isRequired` field in super constructor.

When introducing new `ValidationError` type, it is also required to handle that error in the `ErrorMessages` class for your `FormzField`. Create a `<FieldName>ErrorMessages` class that extends `GenericDorFormzFieldErrorMessages` or some class higher up the class hierarchy and add mappings to message getters (by overriding `messageGetters`) for your new validation errors. Remember to add `...super.messageGetters` to the map, or you'll break handing standard errors implemented in base classes. The message getter methods can bee implmemented either right away with the new `<FieldName>ErrorMessages` - with some generic messages that would fit most use cases, or later, for a specific use case, on a per-page basis.

```dart
class ValueIsTooShort implements ValidationError {
  const ValueIsTooShort();
}

abstract class MinLengthFieldErrorMessages extends GenericDorFormzFieldErrorMessages {
  const MinLengthFieldErrorMessages();

  @override
  @protected
  Map<Type, ErrorMessageGetter> get messageGetters => <Type, ErrorMessageGetter>{
        ...super.messageGetters,
        ValueIsTooShort: getValueIsTooShortMessage,
      };

  String getValueIsTooShortMessage();
}

abstract class MinLengthField extends DorFormzField<String, MinLengthFieldErrorMessages> {
  final int minLength;

  const MinLengthField.pure({
    required super.isRequired,
    required this.minLength,
    super.value,
  }) : super.pure();

  const MinLengthField.dirty({
    required super.isRequired,
    required this.minLength,
    super.value,
  }) : super.dirty();

  const MinLengthField.withError({
    required ValidationError super.error,
    required super.isRequired,
    required this.minLength,
    super.value,
  }) : super.withError();

  @override
  ValidationError? validator(String? newValue) {
    final ValidationError? validationError = super.validator(newValue);
    if (validationError != null) {
      return validationError;
    }
    if (newValue != null && newValue.length < minLength) {
      return const ValueIsTooShort();
    }
    return null;
  }
}

class OptionalMinLengthField extends MinLengthField {
  const OptionalMinLengthField.pure({
    required super.minLength,
    super.value,
  }) : super.pure(isRequired: false);

  const OptionalMinLengthField.dirty({
    required super.minLength,
    super.value,
  }) : super.dirty(
          isRequired: false,
        );

  const OptionalMinLengthField.withError({
    required super.error,
    required super.minLength,
    super.value,
  }) : super.withError(
          isRequired: false,
        );
}

class RequiredMinLengthField extends MinLengthField {
  const RequiredMinLengthField.pure({
    required super.minLength,
    super.value,
  }) : super.pure(isRequired: true);

  const RequiredMinLengthField.dirty({
    required super.minLength,
    super.value,
  }) : super.dirty(isRequired: true);

  const RequiredMinLengthField.withError({
    required super.error,
    required super.minLength,
    super.value,
  }) : super.withError(
          isRequired: true,
        );
}
```

#### Handling external validations

When you need to fail form validation based on some external factors, you can use the `withError` constructor on the `FormzField` classes. This will allow you to pass a custom `ValidationError` that would not be possible to appear during the regular validation process. 

**Remember that when passing new `ValidationError`s via the `withError` constructor, you'll also need to provide an updated `ErrorMessages` class that knows that new `ValidationError` to the `FormzTextField`.**

```dart
// Inside cubit
class UsernameAlreadyTaken implements ValidationError {
  const UsernameAlreadyTaken();
}

Future<void> createAccount() async {
  try {
    createAccountUseCase(credentials);
  } on UsernameTakenException catch (e) {
    emit(state.copyWith(usernameField: RequiredGenericField<String>.withError(UsernameAlreadyTaken())));
  }
}

// create_account_form_validation_messages.dart
class UsernameFieldErrorMessages extends GenericDorFormzFieldErrorMessages {
  const UsernameFieldErrorMessages();

  @override
  @protected
  Map<Type, ErrorMessageGetter> get messageGetters => <Type, ErrorMessageGetter>{
        ...super.messageGetters,
        UsernameAlreadyTaken: getUsernameAlreadyTakenMessage,
      };

  String getUsernameAlreadyTakenMessage() => Strings.current.username_taken_validation_message;
}

// CreateAccountForm widget
Column(
   children: <Widget>[
      FormzTextField<RegisterFormCubit, RegisterFormState>(
         label: context.strings.register_page_username_field_label,
         selector: (RegisterFormState state) => state.usernameField,
         onChanged: cubit.changeUsername,
         validationMessages: const UsernameFieldErrorMessages(),
      ),
      FormzTextField<RegisterFormCubit, RegisterFormState>(
         label: context.strings.register_page_password_field_label,
         selector: (RegisterFormState state) => state.passwordField,
         onChanged: cubit.changePassword,
         validationMessages: const GenericPasswordFieldErrorMessages(),
      ),
      _SubmitButton(onRegister: onRegister),
   ],
),
```

### Forced update

App contains a force update mechanism which compares minimum app version from remote config with the current app version.
If the current app version is lower than the minimum app version, the user will be forced to update the app to use it.

#### Setup

In order to use this mechanism, you need to set `min_app_version` key in Firebase Console. App will compare this value 
with the current app version in the `pubspec.yaml` file. If the current app version is lower than the minimum app version,
the user will be redirected to `ForceUpdatePage` and forced to update the app. `ForceUpdateGuard` is responsible for 
comparing the app versions and redirecting the user to the `ForceUpdatePage`.

`ForceUpdatePage` can redirect user to AppStore/Google Play. Redirecting to AppStore/Google Play requires setting up 
`app_store_page_id` and `google_play_page_id` keys in Firebase Console and providing the correct values for the 
AppStore/Google Play page id. Also you need to change default values for these keys in `FirebaseRemoteConfigDataSource`

### Maintenance mode

The app contains a maintenance mode. When the maintenance mode is enabled, the user will be redirected to the `MaintenanceModePage`.
`MaintenanceModeGuard` is responsible for checking if the maintenance mode is enabled and redirecting the user to the `MaintenanceModePage`.
Maintenance configuration is stored in Firebase Remote Config under the `maintenance_mode` key. It contains information
about the maintenance mode status and maximum app version for which maintenance mode page will be shown.

App listens to any changes in the remote config, so when the maintenance mode is enabled, the user will be redirected to
the `MaintenanceModePage` immediately. There is no need to restart the app.

#### Setup

In order to use this mechanism, you need to set `maintenance_mode` key in Firebase Console. It should be a JSON value 
which looks like this:

```json
{
   "maintenanceActive": false, 
   "reviewAppVersion": "1.0.0"
}
```

`maintenanceActive` value is responsible for enabling/disabling maintenance mode. If it's set to `true`, the user will be 
redirected to the `MaintenanceModePage`.

`reviewAppVersion` value is responsible for setting the maximum app version for which maintenance mode page will be shown.
For example if the `reviewAppVersion` is set to `1.0.0`, the user with the app version lower than `1.0.0` will be redirected to 
`MaintenanceModePage`. It can be used in case of introducing breaking changes in the API, so the app sent to the app 
review can be used without any issues.

### Google Sign in

App contains a Google Sign in mechanism. In order to use it, you need to set up Firebase Console and Google Cloud Console.

- Enable Google Sign-In Authentication in Firebase Console.
- Enable OAuth API in Google Cloud Console and fill out the OAuth consent screen.
- Get SHA-1 and SHA-256 keys for your app. You can do it by running the following command in the terminal:

```sh
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```
or
```sh
./gradlew signingReport
```
in the `android` directory.

- Add SHA-1 and SHA-256 keys to Firebase Console under the Android project settings.
- Update the `google-services.json` and `GoogleService-Info.plist`.
- Once the Google Console project is set up, you need to add the SHA-1 key from the Google Console to Firebase Console, so the Google Sign-In works correctly.
- Add `CFBundleURLTypes` to the `Info.plist` file in the `ios/Runner` directory. If you have dev/stage/prod projects in 
Firebase Console, you need to add a reversed client ID for each project.

```xml
	<key>CFBundleURLTypes</key>
    	<array>
    		<dict>
    			<key>CFBundleTypeRole</key>
    			<string>Editor</string>
    			<key>CFBundleURLSchemes</key>
    			<array>
    				<string>[Update this with a REVERSED_CLIENT_ID from dev GoogleService-Info.plist]</string>
    				<string>[Update this with a REVERSED_CLIENT_ID from stage GoogleService-Info.plist]</string>
    				<string>[Update this with a REVERSED_CLIENT_ID from prod GoogleService-Info.plist]</string>
    			</array>
    		</dict>
    	</array>
```

### Apple Sign In

To implement Apple Sign In in your app, complete these steps:

1. Firebase Console Configuration:
   - Enable Sign in with Apple in Authentication settings

2. Apple Developer Account Setup:
   - Navigate to the Identifiers tab
   - Locate or create your App ID
   - Enable the Sign in with Apple capability

3. Xcode Configuration:
   - Open your project settings
   - Go to Signing & Capabilities
   - Add the Sign in with Apple capability

For Android Support:

1. Create Service ID:
   - In Apple Developer Account, go to Certificates, Identifiers & Profiles > Identifiers
   - Create new Service ID with Sign in with Apple capability
   - Configure with your App ID as Primary App ID
   - Set Return URL: `https://[YOUR_FIREBASE_PROJECT_ID].firebaseapp.com/__/auth/handler`
   - Set Subdomain: `[YOUR_FIREBASE_PROJECT_ID].firebaseapp.com`

2. Generate Authentication Key:
   - In Apple Developer Account go to Keys section
   - Create new key with Sign In with Apple enabled
   - Select your App ID as Primary App ID
   - Download the generated key file

3. Configure Firebase:
   - Go to Authentication > Sign in method > Apple
   - Enter Service ID that you created in the first step
   - Under OAuth code flow configuration, provide:
      - Apple Team ID
      - Key ID that you created in the second step
      - Content of the key file

### Push Notifications

App contains a push notification mechanism. In order to use it, you need to set up Firebase Messaging in Firebase Console.

- Enable Firebase Messaging in Firebase Console.
- Add `Push Notifications` capability in Xcode.
- Create APNs key in Apple Developer Account.
- Go to Firebase Project settings and upload the APNs key. You will also need to provide Key ID and Team ID.

#### Adding new notification type

When adding a new notification type, you need to create a new class that implements `PushNotificationInteractionResult`:

```dart
part of 'push_notification_interaction_result.dart';

class ExampleNewPushNotification with EquatableMixin implements PushNotificationInteractionResult {
  final String exampleData;

  const ExampleNewPushNotification(this.exampleData);

  @override
  List<Object?> get props => <Object?>[exampleData];
}
```

Next add a new enum type in `ForegroundPushNotificationType`:

```dart
enum ForegroundPushNotificationType {
  basicNotification(''),
  exampleNewNotification('exampleNewNotification');

  final String value;

  const ForegroundPushNotificationType(this.value);

  String toJson() => value;
}
```

Then add a new case in the `push_notification_interaction_result.dart` file and create a new instance of the notification class
from the remote message:

```dart
part 'basic_push_notification.dart';
part 'example_new_push_notification.dart';

sealed class PushNotificationInteractionResult {
   static PushNotificationInteractionResult fromRemoteMessage(RemoteMessage message) =>
           switch (ForegroundPushNotificationType.getByValue(message.data['type'])) {
              ForegroundPushNotificationType.basicNotification => const BasicPushNotification(),
              ForegroundPushNotificationType.exampleNewNotification => const ExampleNewPushNotification(message.data['exampleData']),
           } as PushNotificationInteractionResult;
}
```

Next handle the new notification type in the `push_notifications_handler_cubit.dart` file:

```dart
  @visibleForTesting
  Future<void> handleNotificationInteractionEvent(PushNotificationInteractionResult result) async => emit(
        switch (result) {
           BasicPushNotification() => const PushNotificationsHandlerStateNavigateToHome(),
           ExampleNewPushNotification() => const PushNotificationsHandlerStateNavigateToExampleScreen(),
        },
      );
```

Then handle the new `PushNotificationsHandlerState` in the `MaterialApp` widget:

// TODO(tbuczkowski): adapt this for modular navigation
```dart
BlocListener<PushNotificationsHandlerCubit, PushNotificationsHandlerState>(
  listener: (BuildContext context, PushNotificationsHandlerState state) => switch (state) {
      PushNotificationsHandlerStateNavigateToHome() => getIt<GoRouter>().go(const HomeRoute().location),
      PushNotificationsHandlerStateNavigateToExampleScreen() => getIt<GoRouter>().go(const ExampleRoute().location),
      _ => doNothing(),
   },
),
```

You can handle silent notifications the same way.

By default, applications don't show notifications when they are in the foreground. Because of that, the app utilizes
the `flutter_local_notifications` package to show notifications in the foreground for Android. On iOS the app uses
the `setForegroundNotificationPresentationOptions` method from the `FirebaseMessaging` to enable showing notifications 
in the foreground by system.

### Feature flags

App contains a feature flags mechanism. In order to use it, you need to set up Firebase Remote Config in Firebase Console.

- Enable Firebase Remote Config in Firebase Console.
- Add `feature_flags` key in Remote Config. It should be a JSON value which looks like this:

```json
{
   "feature1": true,
   "feature2": false
}
```

- Create a new cubit class that extends `FeatureFlagCubit` for your feature flag
- Override the `featureFlagKey` getter to return your feature flag's key
- Inject the cubit where needed to access the feature flag's state

For example, to add a new feature flag for social sign in:
```dart
const String _socialSignInFeatureFlagKey = 'socialSignIn';

@injectable
class SocialSignInFeatureFlagCubit extends FeatureFlagCubit {
  SocialSignInFeatureFlagCubit(
    super._featureFlagsService,
    super._remoteConfigService,
  );

  @override
  String get featureFlagKey => _socialSignInFeatureFlagKey;
}
```

### Deep Links

App contains a deep links mechanism. In order to use it, you need to make some configurations:

- Go to the `android/app/build.gradle` and update the `manifestPlaceholders.deepLinkHost = 'your.domain.here'` for every flavor.
- Go to Xcode -> Runner -> Signing & Capabilities -> Associated Domains and add or update your domain with `applinks:` prefix for every flavor.
- Update `apple-app-site-association` - under `appIDs` add all your app IDs in the form of `TEAM_ID.BUNDLE_ID`.
- Update `assetlinks.json` file - add your package name and SHA256 fingerprints.
- Upload `apple-app-site-association` and `assetlinks.json` to your server under `.well-known` directory.

If you want to test deep links, you can use following commands:

- on iOS
```sh
xcrun simctl openurl booted https://yourDomain.com/path
```

- on Android
```sh
adb shell am start -a android.intent.action.VIEW -c android.intent.category.BROWSABLE -d https://yourDomain.com/path
```

### Firestore

Some of the features in the app use Firestore. If you don't need Firestore you can remove this from dependencies.
Additionally you will have to remove additional line in `ios/Podfile` which is used to reduce the build time on iOS.

Remove this line from `ios/Podfile`:
```
# An additional step to reduce build times significantly - https://github.com/FirebaseExtended/flutterfire/issues/2751
  pod 'FirebaseFirestore', :git => 'https://github.com/invertase/firestore-ios-sdk-frameworks.git', :tag => '11.8.0'
```

If you plan to use Firestore, remember to update the tag version in above line to the compatible version with other 
Firebase dependencies.

### Error Handling

The app follows a structured approach to error handling that ensures proper error reporting while maintaining clean separation between expected and unexpected errors.

#### Data Layer Error Handling

In the data layer (services, repositories), we use the `Either` pattern to handle expected errors and let the `GenericErrorHandler` manage unexpected ones.

**Example: Get Personal Details Method**

```dart
@override
Future<Either<FirebaseError, PersonalDetails?>> getPersonalDetails(String userId) async {
  try {
    final PersonalDetailsDto? dto = await _firestoreUserDataSource.getPersonalDetails(userId);
    return Success<FirebaseError, PersonalDetails?>(dto?.toDomain());
  } on FirebaseException catch (e, st) {
    getIt<GenericErrorHandler>().silentlyReportError(e, st);

    return Failure<FirebaseError, PersonalDetails?>(FirebaseError(message: e.message));
  }
}
```

**Key Principles:**

1. **Expected Errors**: We only catch specific exceptions that we expect in the given scenario (e.g., `FirebaseException` for Firestore operations)
2. **Unexpected Errors**: Any other exceptions are allowed to bubble up and will be handled by the `GenericErrorHandler` automatically
3. **Error Reporting**: All caught exceptions are reported to the `GenericErrorHandler` with context information, to properly log it and send details to `Crashlytics`
4. **Return Types**: Use `Either<ErrorType, SuccessType>` to return either a success result or a specific error type

#### How Either Flow Works

The `Either` pattern is a functional programming concept that represents a value that can be either a success (`Success`) or a failure (`Failure`). This eliminates the need for throwing exceptions and provides a type-safe way to handle errors.

**Either Structure:**
```dart
sealed class Either<L, R> {
  const Either();
}

class Success<L, R> extends Either<L, R> {
  final R value;
  const Success(this.value);
}

class Failure<L, R> extends Either<L, R> {
  final L error;
  const Failure(this.error);
}
```

**Flow Explanation:**

1. **Service Layer**: Returns `Either<ErrorType, SuccessType>`
   - On success: `Success<ErrorType, SuccessType>(data)`
   - On expected error: `Failure<ErrorType, SuccessType>(specificError)`
   - On unexpected error: Exception bubbles up to `GenericErrorHandler`

2. **Presentation Layer**: Uses `.fold()` to handle both cases
   ```dart
   result.fold(
     (error) => emit(Error(error)),    // Failure case
     (data) => emit(Success(data)),    // Success case
   );
   ```

3. **Benefits**:
   - **Type Safety**: Compiler ensures you handle both success and error cases
   - **No Hidden Exceptions**: All error paths are explicit and visible
   - **Composable**: Can chain operations without nested try-catch blocks
   - **Testable**: Easy to test both success and failure scenarios


#### Presentation Layer Error Handling

In the presentation layer (cubits/blocs), handle the `Either` results and emit appropriate states:

```dart
class PersonalDetailsCubit extends DorCubit<PersonalDetailsState> {
  final UserService _userService;
  
  PersonalDetailsCubit(this._userService) : super(const PersonalDetailsState());

  Future<void> loadPersonalDetails(String userId) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    
    final Either<FirebaseError, PersonalDetails?> result = await _userService.getPersonalDetails(userId);
    
    result.fold(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error.message,
      )),
      (personalDetails) => emit(state.copyWith(
        isLoading: false,
        personalDetails: personalDetails,
      )),
    );
  }
}
```

#### Error Types and Mapping

For complex scenarios, create specific error types and mapping functions. 

**Important**: All specific error types must inherit from `GenericError` class:

```dart
// Define specific error types that inherit from GenericError
sealed class PersonalDetailsError extends GenericError {
  const PersonalDetailsError();
}

class UserNotFound extends PersonalDetailsError {
  const UserNotFound();
}

class UserDisabled extends PersonalDetailsError {
  const UserDisabled();
}
```

If necessary map library errors to domain errors

```dart
PersonalDetailsError mapFirebaseExceptionToPersonalDetailsError(FirebaseError firebaseError) {
  return switch (firebaseError.code) {
    'user-disabled' => UserDisabled(),
    'not-found' => const UserNotFound(),
    _ => throw Exception('Unhandled exception: ${firebaseAuthException.code}'),
  };
}
```

#### Chaining Operations with Either

The Either pattern allows you to chain multiple operations while maintaining error handling throughout the chain. If any operation fails, the entire chain short-circuits and returns the error.

**Example: Chaining User Operations**

```dart
class UserProfileCubit extends DorCubit<UserProfileState> {
  final UserService _userService;
  final AuthService _authService;
  
  UserProfileCubit(this._userService, this._authService) : super(const UserProfileState());

  Future<void> loadUserProfile() async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    
    // Step 1: Get current user
    final LoggedUser? currentUser = _authService.currentUser;
    if (currentUser == null) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: 'No authenticated user',
      ));
      return;
    }

    // Step 2: Get personal details
    final Either<FirebaseError, PersonalDetails?> personalDetailsResult = 
        await _userService.getPersonalDetails(currentUser.id);
    
    personalDetailsResult.fold(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error.message,
      )),
      (personalDetails) async {
        // Step 3: Get user preferences (if personal details exist)
        if (personalDetails == null) {
          emit(state.copyWith(
            isLoading: false,
            errorMessage: 'Personal details not found',
          ));
          return;
        }

        final Either<FirebaseError, UserPreferences> preferencesResult = 
            await _userService.getUserPreferences(currentUser.id);
        
        preferencesResult.fold(
          (error) => emit(state.copyWith(
            isLoading: false,
            errorMessage: error.message,
          )),
          (preferences) => emit(state.copyWith(
            isLoading: false,
            userProfile: UserProfile(
              personalDetails: personalDetails,
              preferences: preferences,
              userId: currentUser.id,
            ),
          )),
        );
      },
    );
  }
}
```

**Key Benefits of Chaining:**

1. **Short-Circuit Behavior**: If any operation fails, subsequent operations are skipped
2. **Error Propagation**: Errors bubble up through the chain automatically
3. **Clean Code**: No nested try-catch blocks or complex error handling
4. **Type Safety**: Each step maintains type safety throughout the chain

#### Best Practices

1. **Specific Error Types**: Create specific error types for different scenarios rather than using generic error messages
2. **GenericError Inheritance**: All specific error types must inherit from `GenericError` class. Feel free to add necessary fields.
3. **Error Context**: Always provide meaningful error messages that help with debugging
4. **User-Friendly Messages**: Transform technical error messages into user-friendly ones in the presentation layer
5. **Error Recovery**: Provide clear paths for users to recover from errors (retry buttons, alternative actions, etc.)

### Splash Screen

The app includes a splash screen implemented using the `flutter_native_splash` package. To update the splash screen, 
follow these steps:

- Replace the `logo_splash.png` file. The best image format to cover all cases is 1152×1152 pixels with a logo that
fits within a circle of 768 pixels in diameter. For more information on image size and resolution, refer to the
package [documentation](https://pub.dev/packages/flutter_native_splash#android-12-support).
- Update the `flutter_native_splash` section in the `pubspec.yaml` file to specify the image path, screen background 
color and icon's background color for Android 12+ (for android 12+ you can specify a background color just for a circle 
which is around the icon.
- Run the following command in the terminal to generate the splash screen:
  ```sh
  dart run flutter_native_splash:create
  ```
