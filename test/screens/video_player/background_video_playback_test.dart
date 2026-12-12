import 'package:flutter_test/flutter_test.dart';
import 'package:plezy/screens/video_player_screen.dart';
import 'package:plezy/services/settings_service.dart';

import '../../test_helpers/prefs.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    resetSharedPreferencesForTest();
    SettingsService.resetForTesting();
  });

  tearDown(SettingsService.resetForTesting);

  test('shouldPauseVideoForBackground respects backgroundPlaybackEnabled on handhelds only', () {
    expect(
      shouldPauseVideoForBackground(
        isHandheld: true,
        isTv: false,
        isAutomotive: false,
        backgroundPlaybackEnabled: true,
      ),
      isFalse,
    );
    expect(
      shouldPauseVideoForBackground(
        isHandheld: true,
        isTv: false,
        isAutomotive: false,
        backgroundPlaybackEnabled: false,
      ),
      isTrue,
    );
    expect(
      shouldPauseVideoForBackground(
        isHandheld: false,
        isTv: true,
        isAutomotive: false,
        backgroundPlaybackEnabled: true,
      ),
      isTrue,
    );
    expect(
      shouldPauseVideoForBackground(
        isHandheld: false,
        isTv: false,
        isAutomotive: true,
        backgroundPlaybackEnabled: true,
      ),
      isTrue,
    );
  });

  test('backgroundVideoPlayback setting defaults to false and persists', () async {
    final settings = await SettingsService.getInstance();
    expect(SettingsService.backgroundVideoPlayback.key, 'background_video_playback');
    expect(SettingsService.backgroundVideoPlayback.defaultValue, isFalse);
    expect(settings.read(SettingsService.backgroundVideoPlayback), isFalse);

    await settings.write(SettingsService.backgroundVideoPlayback, true);
    expect(settings.read(SettingsService.backgroundVideoPlayback), isTrue);
  });
}
