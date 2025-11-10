# fade_clip
> Add fade in/out effects using [FFmpeg](https://www.ffmpeg.org/)

## What is it?
`fade_clip.sh` is a simple shell script that automatically adds fade-in and fade-out effects to both the video and audio of a clip using [FFmpeg](https://www.ffmpeg.org/).

## Installation
### 1. Install FFmpeg
**(on macOS with Homebrew)**
```
brew install ffmpeg
```
**(Ubuntu / Debian)**
```
sudo apt install ffmpeg
```

### 2. Download the Script
```
curl -O https://raw.githubusercontent.com/joshuawenning/fade_clip/refs/heads/main/fade_clip.sh
```

### 3. Make It Executable
```
chmod +x fade_clip.sh
```

## Usage
```
fade_clip <inputfile> [fade_duration_seconds] [--verbose]
```

```
# Quick 1s fade in/out (default)
fade_clip my_video.mp4

# Slower 3s fade in/out
fade_clip my_video.mp4 3

# Verbose mode (show FFmpeg output)
fade_clip my_video.mp4 --verbose
```
## Notes
- The small `-0.05` in the fade-out start time ensures the fade fully finishes before the file ends (avoiding a partial fade bug).
- The script hides FFmpeg’s long log output unless you use `--verbose`.
