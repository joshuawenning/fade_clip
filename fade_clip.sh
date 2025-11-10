#!/bin/bash
# Adds a quick fade in/out (default 1s) to both video and audio
# Usage: fade_clip.sh <inputfile> [fade_duration_seconds] [--verbose]

if [ -z "$1" ]; then
	echo "Usage: fadeclip.sh <inputfile> [fade_duration_seconds] [--verbose]"
	exit 1
fi

INPUT="$1"
FADE_DURATION=${2:-1} # Default = 1 second (quick fade)
VERBOSE=false

# Detect optional flag
if [[ "$3" == "--verbose" || "$2" == "--verbose" ]]; then
	VERBOSE=true
fi

OUTDIR="faded_clips"
mkdir -p "$OUTDIR"

BASENAME=$(basename "$INPUT")
NAME="${BASENAME%.*}"
OUTPUT="$OUTDIR/faded_${NAME}.mp4"

# Get total duration of the input video
DURATION=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$INPUT")
FADEOUT_START=$(echo "$DURATION - $FADE_DURATION - 0.05" | bc)

# Choose verbosity level for ffmpeg
if [ "$VERBOSE" = true ]; then
	FFMPEG_FLAGS=""
	echo "Running FFmpeg in verbose mode . . ."
else
	FFMPEG_FLAGS="-loglevel error -stats"
fi

# Run ffmpeg with fades
ffmpeg $FFMPEG_FLAGS -i "$INPUT" \
	-vf "fade=t=in:st=0:d=$FADE_DURATION,fade=t=out:st=$FADEOUT_START:d=$FADE_DURATION" \
	-af "afade=t=in:st=0:d=$FADE_DURATION,afade=t=out:st=$FADEOUT_START:d=$FADE_DURATION" \
	-y "$OUTPUT"

echo "Done! Output saved as: $OUTPUT"
