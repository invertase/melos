import 'package:melos/src/common/pub_credential.dart';
import 'package:path/path.dart' as p;
import 'package:platform/platform.dart';
import 'package:test/test.dart';

import '../mock_env.dart';

void main() {
  group('dartConfigDir', () {
    test(
      'uses APPDATA on Windows',
      withMockPlatform(
        () => expect(dartConfigDir(), p.join('C:', 'AppData', 'dart')),
        platform: FakePlatform(
          operatingSystem: 'windows',
          environment: {'APPDATA': p.join('C:', 'AppData')},
        ),
      ),
    );

    test(
      'uses Application Support on macOS',
      withMockPlatform(
        () => expect(
          dartConfigDir(),
          p.join('/Users/me', 'Library', 'Application Support', 'dart'),
        ),
        platform: FakePlatform(
          operatingSystem: 'macos',
          environment: {'HOME': '/Users/me'},
        ),
      ),
    );

    test(
      'uses XDG_CONFIG_HOME on Linux',
      withMockPlatform(
        () => expect(dartConfigDir(), p.join('/xdg', 'dart')),
        platform: FakePlatform(
          operatingSystem: 'linux',
          environment: {'HOME': '/home/me', 'XDG_CONFIG_HOME': '/xdg'},
        ),
      ),
    );

    test(
      'falls back to ~/.config on Linux',
      withMockPlatform(
        () => expect(dartConfigDir(), p.join('/home/me', '.config', 'dart')),
        platform: FakePlatform(
          operatingSystem: 'linux',
          environment: {'HOME': '/home/me'},
        ),
      ),
    );

    test(
      'is null when the environment variable is unset',
      withMockPlatform(
        () => expect(dartConfigDir(), isNull),
        platform: FakePlatform(operatingSystem: 'linux', environment: {}),
      ),
    );
  });
}
