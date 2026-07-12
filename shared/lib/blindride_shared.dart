/// Public API of the blindride_shared package.
///
/// Import this single file from user_app, driver_app, or admin_panel to
/// get access to shared constants, theme, widgets, environment config,
/// and Firebase bootstrap code:
///
/// ```dart
/// import 'package:blindride_shared/blindride_shared.dart';
/// ```
library blindride_shared;

export 'constants/app_colors.dart';
export 'constants/app_dimens.dart';
export 'constants/app_constants.dart';
export 'theme/app_theme.dart';
export 'widgets/primary_button.dart';
export 'widgets/app_text_field.dart';
export 'widgets/loading_indicator.dart';
export 'widgets/section_card.dart';
export 'widgets/empty_state.dart';
export 'widgets/voice_action_card.dart';
export 'env/env_config.dart';
export 'firebase/firebase_service.dart';
export 'locale/locale_controller.dart';
