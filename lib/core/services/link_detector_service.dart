enum ExternalPlatform {
  youtube,
  googleClassroom,
  moodle,
  quizizz,
  googleDrive,
  zoom,
  googleMeet,
  pdf,
  article,
  unknown,
}

class LinkDetectorService {
  static ExternalPlatform detect(String url) {
    final uri = Uri.tryParse(url.trim());
    if (uri == null) return ExternalPlatform.unknown;

    final host = uri.host.toLowerCase();
    final path = uri.path.toLowerCase();

    if (host.contains('youtube.com') || host.contains('youtu.be'))
      return ExternalPlatform.youtube;
    if (host.contains('classroom.google.com'))
      return ExternalPlatform.googleClassroom;
    if (host.contains('moodle') || path.contains('/moodle/'))
      return ExternalPlatform.moodle;
    if (host.contains('quizizz.com'))
      return ExternalPlatform.quizizz;
    if (host.contains('drive.google.com'))
      return ExternalPlatform.googleDrive;
    if (host.contains('zoom.us'))
      return ExternalPlatform.zoom;
    if (host.contains('meet.google.com'))
      return ExternalPlatform.googleMeet;
    if (path.endsWith('.pdf') || url.contains('pdf'))
      return ExternalPlatform.pdf;

    return ExternalPlatform.article;
  }

  static String getName(ExternalPlatform p) => switch (p) {
    ExternalPlatform.youtube         => 'YouTube',
    ExternalPlatform.googleClassroom => 'Google Classroom',
    ExternalPlatform.moodle          => 'Moodle',
    ExternalPlatform.quizizz         => 'Quizizz',
    ExternalPlatform.googleDrive     => 'Google Drive',
    ExternalPlatform.zoom            => 'Zoom',
    ExternalPlatform.googleMeet      => 'Google Meet',
    ExternalPlatform.pdf             => 'PDF Document',
    ExternalPlatform.article         => 'Web Article',
    _                                => 'External Link',
  };

  static String getEmoji(ExternalPlatform p) => switch (p) {
    ExternalPlatform.youtube         => '▶️',
    ExternalPlatform.googleClassroom => '📚',
    ExternalPlatform.moodle          => '🎓',
    ExternalPlatform.quizizz         => '⚡',
    ExternalPlatform.googleDrive     => '📂',
    ExternalPlatform.zoom            => '💻',
    ExternalPlatform.googleMeet      => '📹',
    ExternalPlatform.pdf             => '📄',
    ExternalPlatform.article         => '🌍',
    _                                => '🔗',
  };
}