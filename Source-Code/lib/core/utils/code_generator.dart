import 'dart:math';

class CodeGenerator {
  static const _adjectives = <String>['Quiet', 'Calm', 'Gentle', 'Bright', 'Still', 'Kind', 'Soft', 'Brave'];
  static const _nouns = <String>['Fern', 'River', 'Harbor', 'Sparrow', 'Willow', 'Lantern', 'Meadow', 'Ocean'];
  static final Random _random = Random.secure();

  static String generateAlias() {
    final adjective = _adjectives[_random.nextInt(_adjectives.length)];
    final noun = _nouns[_random.nextInt(_nouns.length)];
    final number = 100 + _random.nextInt(900);
    return '$adjective $noun #$number';
  }

  static String generateReferenceCode() {
    final number = 1000 + _random.nextInt(9000);
    return 'CC-$number';
  }

  static String generateId(String prefix) {
    final millis = DateTime.now().millisecondsSinceEpoch;
    final random = _random.nextInt(1 << 32);
    return '${prefix}_${millis.toRadixString(36)}_${random.toRadixString(36)}';
  }
}

