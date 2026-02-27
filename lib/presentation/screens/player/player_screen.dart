import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import '../../../l10n/app_localizations.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import '../../providers/podcast_providers.dart';
import '../../../domain/entities/podcast_entities.dart';

class PlayerScreen extends ConsumerStatefulWidget {
  final String episodeId;
  const PlayerScreen({super.key, required this.episodeId});

  @override
  ConsumerState<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends ConsumerState<PlayerScreen> {
  late AudioPlayer _audioPlayer;
  VideoPlayerController? _videoController;
  ChewieController? _chewieController;
  bool _isVideo = false;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
  }

  void _initAudio(String url) async {
    try {
      await _audioPlayer.setUrl(url);
      _audioPlayer.play();
    } catch (e) {
      debugPrint("Error loading audio: $e");
    }
  }

  void _initVideo(String url) async {
    _videoController = VideoPlayerController.networkUrl(Uri.parse(url));
    await _videoController!.initialize();
    _chewieController = ChewieController(
      videoPlayerController: _videoController!,
      autoPlay: true,
      looping: false,
    );
    setState(() {});
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    _videoController?.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final episodeAsync = ref.watch(episodeDetailProvider(widget.episodeId));
    final l10n = AppLocalizations.of(context)!;
    final type = GoRouterState.of(context).uri.queryParameters['type'] ?? 'audio';
    _isVideo = type == 'video';

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(_isVideo ? l10n.videoPlayer : l10n.audioPlayer),
      ),
      body: episodeAsync.when(
        data: (episode) {
          if (_isVideo && _chewieController == null) {
            _initVideo(episode.videoUrl);
          } else if (!_isVideo && !_audioPlayer.playing) {
            _initAudio(episode.audioUrl);
          }

          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (_isVideo)
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: _chewieController != null
                      ? Chewie(controller: _chewieController!)
                      : const Center(child: CircularProgressIndicator()),
                )
              else
                _buildAudioPlayer(episode),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text(l10n.errorPrefix(e.toString()))),
      ),
    );
  }

  Widget _buildAudioPlayer(Episode episode) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image.network(episode.thumbnailUrl, height: 300, width: 300, fit: BoxFit.cover),
        ),
        const SizedBox(height: 32),
        Text(episode.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
        const SizedBox(height: 8),
        Text(episode.teacherName, style: const TextStyle(color: Colors.white70, fontSize: 18)),
        const SizedBox(height: 32),
        StreamBuilder<Duration>(
          stream: _audioPlayer.positionStream,
          builder: (context, snapshot) {
            final position = snapshot.data ?? Duration.zero;
            final duration = _audioPlayer.duration ?? Duration.zero;
            return Column(
              children: [
                Slider(
                  value: position.inSeconds.toDouble(),
                  max: duration.inSeconds.toDouble(),
                  onChanged: (value) => _audioPlayer.seek(Duration(seconds: value.toInt())),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(_formatDuration(position)),
                      Text(_formatDuration(duration)),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(icon: const Icon(Icons.replay_10, size: 32), onPressed: () => _audioPlayer.seek(Duration(seconds: _audioPlayer.position.inSeconds - 10))),
            const SizedBox(width: 24),
            CircleAvatar(
              radius: 35,
              backgroundColor: Theme.of(context).primaryColor,
              child: StreamBuilder<PlayerState>(
                stream: _audioPlayer.playerStateStream,
                builder: (context, snapshot) {
                  final playing = snapshot.data?.playing ?? false;
                  return IconButton(
                    icon: Icon(playing ? Icons.pause : Icons.play_arrow, size: 40, color: Colors.white),
                    onPressed: playing ? _audioPlayer.pause : _audioPlayer.play,
                  );
                },
              ),
            ),
            const SizedBox(width: 24),
            IconButton(icon: const Icon(Icons.forward_10, size: 32), onPressed: () => _audioPlayer.seek(Duration(seconds: _audioPlayer.position.inSeconds + 10))),
          ],
        ),
      ],
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "${twoDigits(duration.inHours)}:$twoDigitMinutes:$twoDigitSeconds";
  }
}
