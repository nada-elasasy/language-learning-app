class Word {
  const Word(this.en, this.ja, this.kana, this.romaji, this.sound,
      [this.image]);

  final String en;
  final String ja;
  final String kana;
  final String romaji;
  final String sound;
  final String? image;
}
