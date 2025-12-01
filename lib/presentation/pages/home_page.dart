import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_generator/presentation/bloc/video_bloc.dart';
import 'package:video_generator/injection_container.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<VideoBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Video Generator'),
        ),
        body: BlocConsumer<VideoBloc, VideoState>(
          listener: (context, state) {
            if (state.status == VideoStatus.failure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMessage ?? 'An error occurred')),
              );
            } else if (state.status == VideoStatus.success) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Video generated successfully!')),
              );
            }
          },
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildMediaSection(
                    context,
                    title: 'Image',
                    path: state.image?.path,
                    onPick: () => context.read<VideoBloc>().add(PickImageEvent()),
                    icon: Icons.image,
                  ),
                  const SizedBox(height: 16),
                  _buildMediaSection(
                    context,
                    title: 'Audio',
                    path: state.audio?.path,
                    onPick: () => context.read<VideoBloc>().add(PickAudioEvent()),
                    icon: Icons.audiotrack,
                  ),
                  const SizedBox(height: 32),
                  if (state.status == VideoStatus.generating)
                    const Center(child: CircularProgressIndicator())
                  else
                    ElevatedButton(
                      onPressed: state.image != null && state.audio != null
                          ? () => context.read<VideoBloc>().add(GenerateVideoEvent())
                          : null,
                      child: const Text('Generate Video'),
                    ),
                  const SizedBox(height: 16),
                  if (state.status == VideoStatus.success && state.videoPath != null)
                    Column(
                      children: [
                        const Text('Video Ready!', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        ElevatedButton.icon(
                          onPressed: () => context.read<VideoBloc>().add(ShareVideoEvent()),
                          icon: const Icon(Icons.share),
                          label: const Text('Share Video'),
                        ),
                      ],
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMediaSection(
    BuildContext context, {
    required String title,
    required String? path,
    required VoidCallback onPick,
    required IconData icon,
  }) {
    return Card(
      child: InkWell(
        onTap: onPick,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(icon, size: 40),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(
                      path != null ? path.split('/').last : 'Tap to select',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: path != null ? Colors.black : Colors.grey,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (path != null) const Icon(Icons.check_circle, color: Colors.green),
            ],
          ),
        ),
      ),
    );
  }
}
