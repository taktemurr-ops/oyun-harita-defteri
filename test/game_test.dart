import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_harita_defteri/oyun_harita_defteri.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(haritaDefteriConfig.title.length, 33);
    expect(haritaDefteriConfig.tagline.length, 33);
    for (final s in haritaDefteriConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(haritaDefteriConfig.gameId, haritaDefteriId);
    expect(haritaDefteriRules.gameId, haritaDefteriId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(haritaDefteriRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: haritaDefteriId, optionalMechanics: haritaDefteriRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(haritaDefteriRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
