import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:toku/models/number.dart';

class Iteminfo extends StatelessWidget {
  const Iteminfo({Key? key, required this.item}) : super(key: key);

  final ItemModel item;

  static final AudioPlayer _player = AudioPlayer();

  Future<void> _playSound() async {
    await _player.stop();
    await _player.play(AssetSource(item.sound));
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(item.jpName,
                  style: const TextStyle(fontSize: 22, color: Colors.white)),
              Text(item.enName,
                  style: const TextStyle(fontSize: 18, color: Colors.white70)),
            ],
          ),
        ),
        IconButton(
          onPressed: _playSound,
          icon: const Icon(Icons.play_arrow, color: Colors.white, size: 30),
        ),
      ],
    );
  }
}
