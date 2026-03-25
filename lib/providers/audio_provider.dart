import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';

final ttsProvider = Provider<FlutterTts>((ref) {
  final tts = FlutterTts();
  tts.setLanguage("en-US");
  tts.setSpeechRate(0.5);
  tts.setVolume(1.0);
  tts.setPitch(1.0);
  return tts;
});

final audioStateProvider =
    StateNotifierProvider<AudioStateNotifier, AudioState>((ref) {
      return AudioStateNotifier(ref);
    });

class AudioState {
  final bool isRecording;
  final bool isSpeaking;

  AudioState({this.isRecording = false, this.isSpeaking = false});

  AudioState copyWith({bool? isRecording, bool? isSpeaking}) {
    return AudioState(
      isRecording: isRecording ?? this.isRecording,
      isSpeaking: isSpeaking ?? this.isSpeaking,
    );
  }
}

class AudioStateNotifier extends StateNotifier<AudioState> {
  final Ref ref;

  AudioStateNotifier(this.ref) : super(AudioState()) {
    _initTtsCallbacks();
  }

  void _initTtsCallbacks() {
    final tts = ref.read(ttsProvider);
    tts.setStartHandler(() {
      setSpeaking(true);
    });
    tts.setCompletionHandler(() {
      setSpeaking(false);
    });
    tts.setErrorHandler((msg) {
      setSpeaking(false);
    });
  }

  void setRecording(bool recording) {
    state = state.copyWith(isRecording: recording);
  }

  void setSpeaking(bool speaking) {
    state = state.copyWith(isSpeaking: speaking);
  }

  Future<void> speak(String text) async {
    final tts = ref.read(ttsProvider);
    await tts.speak(text);
  }
}
