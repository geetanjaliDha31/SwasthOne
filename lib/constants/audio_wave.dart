import 'package:flutter/material.dart';
import 'package:avatar_glow/avatar_glow.dart';
import 'package:audio_waveforms/audio_waveforms.dart';

class WaveMicButton extends StatefulWidget {
  final bool isListening;
  final VoidCallback onTap;
  const WaveMicButton({required this.isListening, required this.onTap, Key? key}) : super(key: key);

  @override
  State<WaveMicButton> createState() => _WaveMicButtonState();
}

class _WaveMicButtonState extends State<WaveMicButton> {
  late RecorderController recorderController;

  @override
  void initState() {
    super.initState();
    recorderController = RecorderController(); // controller for waveform
  }

  @override
  void dispose() {
    recorderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Show waveform only if listening
        if (widget.isListening)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: AudioWaveforms(
              enableGesture: false,
              size: Size(MediaQuery.of(context).size.width * 0.75, 40),
              recorderController: recorderController,
              waveStyle: const WaveStyle(
                waveColor: Colors.blue,
                extendWaveform: true,
                showMiddleLine: false,
              ),
            ),
          ),
        AvatarGlow(
          glowRadiusFactor: 50.0,
          animate: widget.isListening,
          glowColor: Colors.blue,
          duration: const Duration(milliseconds: 1000),
          child: GestureDetector(
            onTap: widget.onTap,
            child: CircleAvatar(
              backgroundColor: widget.isListening ? Colors.blue : Colors.grey[300],
              radius: 32,
              child: Icon(
                widget.isListening ? Icons.mic : Icons.mic_none,
                size: 32,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
