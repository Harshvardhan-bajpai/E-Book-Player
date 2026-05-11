import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/player_provider.dart';

class PlayerScreen extends ConsumerStatefulWidget {
  final String path;

  const PlayerScreen({
    super.key,
    required this.path,
  });

  @override
  ConsumerState<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends ConsumerState<PlayerScreen> {
  bool isPlaying = false;

  double playbackSpeed = 1.0;

  final List<double> speeds = [
    0.75,
    1.0,
    1.25,
    1.5,
    2.0,
  ];

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      final handler = ref.read(audioHandlerProvider);

      await handler.playAudio(widget.path);

      setState(() {
        isPlaying = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final handler = ref.read(audioHandlerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Now Playing'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.headphones,
              size: 120,
            ),

            const SizedBox(height: 30),

            Text(
              widget.path.split('/').last,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            StreamBuilder(
              stream: handler.player.positionStream,
              builder: (context, snapshot) {
                final position =
                    snapshot.data ?? Duration.zero;

                final duration =
                    handler.player.duration ?? Duration.zero;

                return Column(
                  children: [
                    Slider(
                      value: position.inSeconds
                          .toDouble()
                          .clamp(
                            0,
                            duration.inSeconds.toDouble() + 1,
                          ),
                      max:
                          duration.inSeconds.toDouble() + 1,
                      onChanged: (value) async {
                        await handler.player.seek(
                          Duration(
                            seconds: value.toInt(),
                          ),
                        );
                      },
                    ),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${position.inMinutes}:${(position.inSeconds % 60).toString().padLeft(2, '0')}',
                        ),
                        Text(
                          '${duration.inMinutes}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}',
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                final currentIndex =
                    speeds.indexOf(playbackSpeed);

                final nextIndex =
                    (currentIndex + 1) % speeds.length;

                final newSpeed = speeds[nextIndex];

                await handler.player.setSpeed(newSpeed);

                setState(() {
                  playbackSpeed = newSpeed;
                });
              },
              child: Text('${playbackSpeed}x'),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  iconSize: 50,
                  onPressed: () async {
                    final current =
                        handler.player.position;

                    await handler.player.seek(
                      current -
                          const Duration(seconds: 10),
                    );
                  },
                  icon: const Icon(Icons.replay_10),
                ),

                const SizedBox(width: 20),

                IconButton(
                  iconSize: 80,
                  icon: Icon(
                    isPlaying
                        ? Icons.pause_circle
                        : Icons.play_circle,
                  ),
                  onPressed: () async {
                    if (isPlaying) {
                      await handler.pause();
                    } else {
                      await handler.play();
                    }

                    setState(() {
                      isPlaying = !isPlaying;
                    });
                  },
                ),

                const SizedBox(width: 20),

                IconButton(
                  iconSize: 50,
                  onPressed: () async {
                    final current =
                        handler.player.position;

                    await handler.player.seek(
                      current +
                          const Duration(seconds: 10),
                    );
                  },
                  icon: const Icon(Icons.forward_10),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}