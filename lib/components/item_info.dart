import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:toku/models/word.dart';

class Iteminfo extends StatelessWidget {
  const Iteminfo({super.key, required this.word});

  final Word word;

  static final AudioPlayer _player = AudioPlayer();

  Future<void> _playSound() async {
    await _player.stop();
    await _player.play(AssetSource(word.sound));
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 0, 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(word.ja,
                    style:
                        const TextStyle(fontSize: 22, color: Colors.white)),
                Text('${word.kana}  •  ${word.romaji}',
                    style:
                        const TextStyle(fontSize: 14, color: Colors.white)),
                Text(word.en,
                    style:
                        const TextStyle(fontSize: 16, color: Colors.white70)),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Play ${word.en}',
            onPressed: _playSound,
            icon: const Icon(Icons.play_arrow, color: Colors.white, size: 30),
          ),
        ],
      ),
    );
  }
}
