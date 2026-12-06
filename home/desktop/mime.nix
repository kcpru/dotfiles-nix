# Default XDG MIME application associations (browser, PDF, images, video/audio)
{ ... }:

let
  browser = [ "firefox.desktop" ];
  pdfViewer = [ "org.pwmt.zathura.desktop" ];
  imageViewer = [ "imv.desktop" ];
  videoPlayer = [ "mpv.desktop" ];
in
{
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      # Web & HTML
      "text/html" = browser;
      "x-scheme-handler/http" = browser;
      "x-scheme-handler/https" = browser;
      "x-scheme-handler/about" = browser;
      "x-scheme-handler/unknown" = browser;

      # Documents (PDF, PostScript, DjVu, EPUB)
      "application/pdf" = pdfViewer;
      "application/postscript" = pdfViewer;
      "image/vnd.djvu" = pdfViewer;
      "application/epub+zip" = pdfViewer;

      # Images
      "image/png" = imageViewer;
      "image/jpeg" = imageViewer;
      "image/jpg" = imageViewer;
      "image/gif" = imageViewer;
      "image/webp" = imageViewer;
      "image/bmp" = imageViewer;
      "image/tiff" = imageViewer;
      "image/avif" = imageViewer;
      "image/svg+xml" = imageViewer;

      # Video & Audio
      "video/mp4" = videoPlayer;
      "video/x-matroska" = videoPlayer;
      "video/webm" = videoPlayer;
      "video/quicktime" = videoPlayer;
      "video/x-msvideo" = videoPlayer;
      "video/mpeg" = videoPlayer;
      "video/ogg" = videoPlayer;
      "audio/mpeg" = videoPlayer;
      "audio/flac" = videoPlayer;
      "audio/ogg" = videoPlayer;
      "audio/wav" = videoPlayer;
      "audio/mp4" = videoPlayer;
      "audio/opus" = videoPlayer;
    };
  };

  # KDE Plasma may rewrite mimeapps.list; force-overwrite during HM activation
  xdg.configFile."mimeapps.list".force = true;
}

