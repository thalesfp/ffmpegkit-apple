#!/usr/bin/env bash
# Prints the FFmpeg configure options that build only the components SimpleIPTV uses.
# With --check, confirms that config_components.h of a finished build has every component of the lists.
# FFmpeg's configure only warns about a name it does not know, and turns a component off without a message when a dependency is missing.
set -euo pipefail

# Transcoder.swift writes H.264, AAC and HLS. FFmpeg maps a text subtitle of the input to webvtt by itself for HLS.
encoders=(aac h264_videotoolbox webvtt)
muxers=(hls mpegts)

# scale is the only filter of the app's arguments. fftools/ffmpeg_filter.c and libavfilter insert the other filters:
# conversion (format, aformat, aresample), rotation and mirroring from the display matrix, cropping, and trim after a seek.
filters=(aformat anull aresample atrim crop format hflip null rotate scale transpose trim vflip)

# libavformat adds these by name when it reads the parameters of a stream or writes MPEG-TS and MP4.
bsfs=(aac_adtstoasc extract_extradata h264_mp4toannexb hevc_mp4toannexb null vp9_superframe vp9_superframe_split)

# What live channels, radio channels, movies and episodes from providers contain.
decoders=(
  # video
  h264 hevc av1 vp8 vp9 mpeg1video mpeg2video mpegvideo mpeg4 vc1 cavs theora vp3
  msmpeg4v1 msmpeg4v2 msmpeg4v3 wmv1 wmv2 wmv3 h263 h263i h263p flv vp6 vp6a vp6f rv10 rv20 rv30 rv40 mjpeg dvvideo rawvideo
  # audio
  aac aac_latm ac3 eac3 dca mlp truehd mp1 mp2 mp3float opus vorbis flac alac tta wavpack
  wmav1 wmav2 wmapro wmalossless cook sipr ra_144 ra_288 atrac3 speex nellymoser s302m
  adpcm_g726 adpcm_ima_qt adpcm_ima_wav adpcm_ms adpcm_swf
  pcm_alaw pcm_bluray pcm_dvd pcm_f32be pcm_f32le pcm_f64be pcm_f64le pcm_mulaw pcm_s8 pcm_s16be pcm_s16le
  pcm_s24be pcm_s24le pcm_s32be pcm_s32le pcm_u8 pcm_u16be pcm_u16le
  # subtitles
  ass ccaption dvbsub dvdsub movtext pgssub srt ssa subrip text webvtt xsub
  # cover pictures
  bmp gif png webp
)
demuxers=(
  aac ac3 asf asf_o avi cavsvideo dts dtshd dv eac3 flac flv h264 hevc hls live_flv loas m4v matroska mov mp3 mpegps mpegts
  mpegtsraw mpegvideo mpjpeg ogg rm rtp rtsp sdp srt truehd vc1 wav webvtt
)

kinds=(encoder muxer filter bsf decoder demuxer)

if [[ "${1:-}" == "--check" ]]; then
  header="${2:?usage: ffmpeg-components.sh [--check <path to config_components.h>]}"
  for kind in "${kinds[@]}"; do
    names="${kind}s[@]"
    for name in "${!names}"; do
      macro="$(tr '[:lower:]' '[:upper:]' <<< "CONFIG_${name}_${kind}")"
      grep -q "^#define $macro 1$" "$header" || { echo "$header: $macro is not on"; exit 1; }
    done
  done
  echo "$header: every listed component is on"
  exit 0
fi

for kind in "${kinds[@]}"; do
  names="${kind}s[*]"
  echo "--disable-${kind}s --enable-${kind}=$(tr ' ' ',' <<< "${!names}")"
done
# FFmpeg's VVC parser brings in the H.266 bitstream reader (0.1 MB). AVPlayer has no VVC decoder, and the VVC decoder is not in the list.
echo "--disable-parser=vvc"
