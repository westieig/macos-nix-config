# ytv <url>   video: best <=1080p, mp4 (zsh: drop "&si=..." or escape the &)
# ytm <url>   audio: 320k mp3 -> ~/Downloads/yt-dlp/music
#             (works for YouTube Music links and normal playlists)
{ config, ... }:
let
  dir = "${config.home.homeDirectory}/Downloads/yt-dlp";
in
{
  programs.yt-dlp = {
    enable = true;

    settings = {
      paths = "home:${dir}";
      output = ''"%(title)s [%(id)s].%(ext)s"'';

      # 1080p, or the best thing below it
      format = "bv*[height<=1080]+ba/b[height<=1080]";
      format-sort = "res:1080,vcodec:h264,acodec:aac";
      merge-output-format = "mp4";

      # Keep the sane defaults already in place
      match-filter = ''"!is_live & duration > 60"'';
      ignore-errors = true;
      download-archive = "${dir}/archive.txt";
      embed-metadata = true;
      embed-thumbnail = true;
      embed-chapters = true;
      convert-thumbnails = "jpg";
      downloader = "aria2c";
      downloader-args = "aria2c:'-c -x16 -s16 -k1M'";
      retries = 10;
      fragment-retries = 10;
    };
  };

  home.shellAliases = {
    ytv = "noglob yt-dlp";
    ytm = "noglob yt-dlp --no-download-archive -f ba/b -x --audio-format mp3 --audio-quality 320K --paths home:${dir}/music -o '%(title)s.%(ext)s'";
  };
}
