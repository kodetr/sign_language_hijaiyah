import 'package:flutter/material.dart';
import '../../models/models.dart';
import 'control_button.dart';

/// A widget containing camera control buttons
class CameraControls extends StatelessWidget {
  const CameraControls({
    super.key,
    required this.currentZoomLevel,
    required this.isFrontCamera,
    required this.activeSlider,
    required this.onZoomChanged,
    required this.onSliderToggled,
    required this.onCameraFlipped,
    required this.isLandscape,
    required this.isMuted,
    required this.onVolume,
    required this.onViewhijaiyah,
  });

  final double currentZoomLevel;
  final bool isFrontCamera;
  final SliderType activeSlider;
  final ValueChanged<double> onZoomChanged;
  final ValueChanged<SliderType> onSliderToggled;
  final VoidCallback onCameraFlipped;
  final bool isLandscape;
  final bool isMuted;
  final VoidCallback onVolume;
  final VoidCallback onViewhijaiyah;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: EdgeInsets.only(right: isLandscape ? 8 : 16),
              child: Column(
                mainAxisSize: MainAxisSize.min, // biar pas di tengah
                children: [
                  ControlButton(
                    content: Icons.flip_camera_ios,
                    onPressed: onCameraFlipped,
                  ),
                   SizedBox(height: isLandscape ? 8 : 12),
                  if (!isFrontCamera)
                    ControlButton(
                      content: '${currentZoomLevel.toStringAsFixed(1)}x',
                      onPressed: () => onZoomChanged(
                        currentZoomLevel < 0.75
                            ? 1.0
                            : currentZoomLevel < 2.0
                            ? 3.0
                            : 0.5,
                      ),
                    ),
                  SizedBox(height: isLandscape ? 8 : 12),
                  ControlButton(
                    content: Icons.layers,
                    onPressed: () => onSliderToggled(SliderType.numItems),
                  ),
                  SizedBox(height: isLandscape ? 8 : 12),
                  ControlButton(
                    content: Icons.adjust,
                    onPressed: () => onSliderToggled(SliderType.confidence),
                  ),
                  SizedBox(height: isLandscape ? 8 : 12),
                  ControlButton(
                    content: Icons.copy,
                    onPressed: () => onSliderToggled(SliderType.iou),
                  ),
                  SizedBox(height: isLandscape ? 8 : 12),
                  ControlButton(
                    content: isMuted ? Icons.volume_off : Icons.volume_up,
                    onPressed: onVolume,
                  ),
                  SizedBox(height: isLandscape ? 8 : 12),
                  ControlButton(
                    content: Icons.view_agenda,
                    onPressed: onViewhijaiyah,
                  ),
                ],
              ),
            ),
          ),
        ),

        // Positioned(
        //   top: isLandscape ? 32 : 16,
        //   right: isLandscape ? 32 : 16,
        //   child: SafeArea(
        //     child: CircleAvatar(
        //       radius: isLandscape ? 20 : 24,
        //       backgroundColor: Colors.black.withValues(alpha: 0.5),
        //       child: IconButton(
        //         icon: const Icon(Icons.flip_camera_ios, color: Colors.white),
        //         onPressed: onCameraFlipped,
        //       ),
        //     ),
        //   ),
        // ),
      ],
    );
  }
}
