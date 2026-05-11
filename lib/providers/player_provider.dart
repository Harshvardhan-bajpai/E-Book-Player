import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/audio_handler.dart';

final audioHandlerProvider = Provider<MyAudioHandler>((ref) {
  return MyAudioHandler();
});