# FFmpeg Media Manipulation Tool

A menu-driven shell tool for image, logo, and video manipulation powered by FFmpeg.

![Shell Script](https://img.shields.io/badge/Shell-zsh-blue)
![FFmpeg](https://img.shields.io/badge/Powered%20by-FFmpeg-green)

## Features

### Logo Operations
- **Resize Logo** - 28 platform-specific presets with transparent padding support

  | Category | Presets |
  |----------|---------|
  | **Website** | Header (250x100, 400x100), Email Signature (300x75), Favicons (16x16, 32x32, 48x48), OG Image (1200x630) |
  | **Social Media** | Facebook Profile/Cover, Twitter/X Profile/Header, LinkedIn Profile/Cover, YouTube Profile/Banner, Instagram Profile/Square, TikTok Profile, Pinterest Profile |
  | **App Icons** | App Store/Play Store (1024x1024), Standard (512x512), Android Web (192x192), Apple Touch (180x180), Small (120x120) |
  | **General** | Square Medium (500x500), Square Large (1000x1000), High-Res Master (3000x3000) |

### Image Operations
- **Resize Image** - Presets for App Store Connect, Google Play Store, icons, and social media
- **Convert Image Format** - Convert between PNG, JPG, WebP, GIF, and BMP
- **Crop Image** - Crop with custom dimensions or center-crop

### Video Operations
- **Compress Video** - Quality presets (High/Medium/Low) or custom target file size
- **Resize Video** - Presets for 4K, 1440p, 1080p, 720p, 480p, Instagram, TikTok, YouTube Shorts
- **Convert Video Format** - Convert between MP4, MOV, AVI, MKV, WebM, and GIF
- **Extract Frame** - Extract a single frame from a video at any timestamp

## Prerequisites

- **macOS** (uses zsh)
- **FFmpeg** installed

```bash
brew install ffmpeg
```

## Installation

```bash
git clone https://github.com/<your-username>/FFmpeg-Tool.git
cd FFmpeg-Tool
chmod +x ffmpeg-media-tool.sh
```

## Usage

```bash
./ffmpeg-media-tool.sh
```

The interactive menu will guide you through each operation:

```
╔════════════════════════════════════════════╗
║     FFmpeg Media Manipulation Tool        ║
╔════════════════════════════════════════════╗

Main Menu
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Logo Operations:
  1) Resize Logo (platform presets)

Image Operations:
  2) Resize Image (with presets)
  3) Convert Image Format
  4) Crop Image

Video Operations:
  5) Compress Video
  6) Resize Video
  7) Convert Video Format
  8) Extract Frame from Video

  0) Exit
```

## Logo Size Reference

Quick reference for common logo dimensions across platforms:

| Platform | Type | Size (px) |
|----------|------|-----------|
| Website | Header (small) | 250x100 |
| Website | Header (large) | 400x100 |
| Website | Favicon | 16x16 / 32x32 / 48x48 |
| Website | OG Image | 1200x630 |
| Email | Signature | 300x75 |
| Facebook | Profile | 170x170 |
| Facebook | Cover | 820x312 |
| Twitter/X | Profile | 400x400 |
| Twitter/X | Header | 1500x500 |
| LinkedIn | Profile | 400x400 |
| LinkedIn | Cover | 1128x191 |
| YouTube | Profile | 800x800 |
| YouTube | Banner | 2560x1440 |
| Instagram | Profile | 320x320 |
| Instagram | Square | 1080x1080 |
| TikTok | Profile | 512x512 |
| Pinterest | Profile | 1200x1200 |
| App Store | Icon | 1024x1024 |
| Android | Web Icon | 192x192 |
| iOS | Touch Icon | 180x180 |

## Resize Methods

Each resize operation offers three methods:

1. **Scale and Pad** - Fits the image within the target dimensions while preserving aspect ratio. Empty space is filled with transparent padding (recommended for logos).
2. **Scale and Crop** - Scales the image to fill the entire area, cropping edges as needed.
3. **Force Stretch** - Stretches the image to exact dimensions, ignoring aspect ratio.

## License

MIT
