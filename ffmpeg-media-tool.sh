#!/bin/zsh

# FFmpeg Media Manipulation Tool
# A menu-driven tool for image and video manipulation

# Colors for better UI
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to display header
show_header() {
    clear
    echo "${BLUE}╔════════════════════════════════════════════╗${NC}"
    echo "${BLUE}║     FFmpeg Media Manipulation Tool        ║${NC}"
    echo "${BLUE}╔════════════════════════════════════════════╗${NC}"
    echo ""
}

# Function to check if file exists
check_file() {
    if [[ ! -f "$1" ]]; then
        echo "${RED}Error: File '$1' not found!${NC}"
        return 1
    fi
    return 0
}

# Function to resize logo with platform-specific presets
resize_logo() {
    show_header
    echo "${GREEN}Logo Resize - Platform Presets${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "Select logo preset size:"
    echo ""
    echo "${YELLOW}Website:${NC}"
    echo "  1) 250x100  (Website Header - Small)"
    echo "  2) 400x100  (Website Header - Large)"
    echo "  3) 300x75   (Email Signature)"
    echo "  4) 16x16    (Favicon - Small)"
    echo "  5) 32x32    (Favicon - Medium)"
    echo "  6) 48x48    (Favicon - Large)"
    echo "  7) 1200x630 (Open Graph / OG Image)"
    echo ""
    echo "${YELLOW}Social Media Logos:${NC}"
    echo "  8) 170x170  (Facebook Profile)"
    echo "  9) 820x312  (Facebook Cover)"
    echo " 10) 400x400  (Twitter/X Profile)"
    echo " 11) 1500x500 (Twitter/X Header)"
    echo " 12) 400x400  (LinkedIn Profile)"
    echo " 13) 1128x191 (LinkedIn Cover)"
    echo " 14) 800x800  (YouTube Profile)"
    echo " 15) 2560x1440 (YouTube Banner)"
    echo " 16) 320x320  (Instagram Profile)"
    echo " 17) 1080x1080 (Instagram Square Logo)"
    echo " 18) 512x512  (TikTok Profile)"
    echo " 19) 1200x1200 (Pinterest Profile)"
    echo ""
    echo "${YELLOW}App Icons:${NC}"
    echo " 20) 1024x1024 (App Store / Play Store)"
    echo " 21) 512x512   (Standard App Icon)"
    echo " 22) 192x192   (Android Web Icon)"
    echo " 23) 180x180   (Apple Touch Icon)"
    echo " 24) 120x120   (Small App Icon)"
    echo ""
    echo "${YELLOW}General Purpose:${NC}"
    echo " 25) 500x500   (Square Logo - Medium)"
    echo " 26) 1000x1000 (Square Logo - Large)"
    echo " 27) 3000x3000 (High-Res Master Logo)"
    echo " 28) Custom dimensions"
    echo "  0) Back to main menu"
    echo ""
    read -r "choice?Enter choice: "

    case $choice in
        1) width=250; height=100 ;;
        2) width=400; height=100 ;;
        3) width=300; height=75 ;;
        4) width=16; height=16 ;;
        5) width=32; height=32 ;;
        6) width=48; height=48 ;;
        7) width=1200; height=630 ;;
        8) width=170; height=170 ;;
        9) width=820; height=312 ;;
        10) width=400; height=400 ;;
        11) width=1500; height=500 ;;
        12) width=400; height=400 ;;
        13) width=1128; height=191 ;;
        14) width=800; height=800 ;;
        15) width=2560; height=1440 ;;
        16) width=320; height=320 ;;
        17) width=1080; height=1080 ;;
        18) width=512; height=512 ;;
        19) width=1200; height=1200 ;;
        20) width=1024; height=1024 ;;
        21) width=512; height=512 ;;
        22) width=192; height=192 ;;
        23) width=180; height=180 ;;
        24) width=120; height=120 ;;
        25) width=500; height=500 ;;
        26) width=1000; height=1000 ;;
        27) width=3000; height=3000 ;;
        28)
            read -r "width?Enter width: "
            read -r "height?Enter height: "
            ;;
        0) return ;;
        *)
            echo "${RED}Invalid choice!${NC}"
            sleep 2
            return
            ;;
    esac

    echo ""
    read -r "input_file?Enter input logo file path: "
    check_file "$input_file" || { sleep 2; return; }

    # Get file extension
    ext="${input_file##*.}"
    base="${input_file%.*}"
    output_file="${base}_${width}x${height}.${ext}"

    echo ""
    echo "Resize method:"
    echo "1) Scale and pad (fit with transparent padding - recommended for logos)"
    echo "2) Scale and crop (fill entire area)"
    echo "3) Force stretch (ignore aspect ratio)"
    read -r "method?Enter method (1-3): "

    case $method in
        1)
            # Scale and pad with transparency (best for logos)
            filter="scale=${width}:${height}:force_original_aspect_ratio=decrease,pad=${width}:${height}:(ow-iw)/2:(oh-ih)/2:color=0x00000000"
            ;;
        2)
            # Scale and crop
            filter="scale=${width}:${height}:force_original_aspect_ratio=increase,crop=${width}:${height}"
            ;;
        3)
            # Force stretch
            filter="scale=${width}:${height}"
            ;;
        *)
            echo "${RED}Invalid method!${NC}"
            sleep 2
            return
            ;;
    esac

    echo ""
    echo "${YELLOW}Processing logo...${NC}"
    ffmpeg -i "$input_file" -vf "$filter" -y "$output_file"

    if [[ $? -eq 0 ]]; then
        echo ""
        echo "${GREEN}✓ Success! Logo saved to: $output_file${NC}"
        # Show file size
        new_size=$(ls -lh "$output_file" | awk '{print $5}')
        echo "File size: $new_size"
    else
        echo "${RED}✗ Error during logo resize!${NC}"
    fi

    echo ""
    read -r "dummy?Press Enter to continue..."
}

# Function to resize image with presets
resize_image_preset() {
    show_header
    echo "${GREEN}Image Resize - Preset Dimensions${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "Select preset size:"
    echo ""
    echo "${YELLOW}App Store Connect:${NC}"
    echo "  1) 1242x2688 (iPhone 14 Pro Max)"
    echo "  2) 1242x2208 (iPhone 8 Plus)"
    echo "  3) 2048x2732 (iPad Pro 12.9\")"
    echo "  4) 1284x2778 (iPhone 15 Pro Max)"
    echo ""
    echo "${YELLOW}Google Play Store:${NC}"
    echo "  5) 1242x2208 (Phone)"
    echo "  6) 2048x2732 (Tablet)"
    echo ""
    echo "${YELLOW}Icons:${NC}"
    echo "  7) 1024x1024 (App Icon)"
    echo "  8) 512x512 (Standard Icon)"
    echo "  9) 192x192 (Web Icon)"
    echo " 10) 180x180 (iOS Icon)"
    echo " 11) 120x120 (Small Icon)"
    echo ""
    echo "${YELLOW}Social Media:${NC}"
    echo " 12) 1080x1080 (Instagram Square)"
    echo " 13) 1080x1920 (Instagram Story)"
    echo " 14) 1200x628 (Facebook Post)"
    echo " 15) 1024x512 (Twitter Header)"
    echo ""
    echo " 16) Custom dimensions"
    echo "  0) Back to main menu"
    echo ""
    read -r "choice?Enter choice: "

    case $choice in
        1) width=1242; height=2688 ;;
        2) width=1242; height=2208 ;;
        3) width=2048; height=2732 ;;
        4) width=1284; height=2778 ;;
        5) width=1242; height=2208 ;;
        6) width=2048; height=2732 ;;
        7) width=1024; height=1024 ;;
        8) width=512; height=512 ;;
        9) width=192; height=192 ;;
        10) width=180; height=180 ;;
        11) width=120; height=120 ;;
        12) width=1080; height=1080 ;;
        13) width=1080; height=1920 ;;
        14) width=1200; height=628 ;;
        15) width=1024; height=512 ;;
        16) 
            read -r "width?Enter width: "
            read -r "height?Enter height: "
            ;;
        0) return ;;
        *) 
            echo "${RED}Invalid choice!${NC}"
            sleep 2
            return
            ;;
    esac

    echo ""
    read -r "input_file?Enter input file path: "
    check_file "$input_file" || { sleep 2; return; }

    # Get file extension
    ext="${input_file##*.}"
    base="${input_file%.*}"
    output_file="${base}_${width}x${height}.${ext}"

    echo ""
    echo "Resize method:"
    echo "1) Scale and crop (fill entire area)"
    echo "2) Scale and pad (fit with transparent/white padding)"
    echo "3) Force stretch (ignore aspect ratio)"
    read -r "method?Enter method (1-3): "

    case $method in
        1)
            # Scale and crop
            filter="scale=${width}:${height}:force_original_aspect_ratio=increase,crop=${width}:${height}"
            ;;
        2)
            # Scale and pad
            filter="scale=${width}:${height}:force_original_aspect_ratio=decrease,pad=${width}:${height}:(ow-iw)/2:(oh-ih)/2:color=white@0"
            ;;
        3)
            # Force stretch
            filter="scale=${width}:${height}"
            ;;
        *)
            echo "${RED}Invalid method!${NC}"
            sleep 2
            return
            ;;
    esac

    echo ""
    echo "${YELLOW}Processing...${NC}"
    ffmpeg -i "$input_file" -vf "$filter" -y "$output_file"

    if [[ $? -eq 0 ]]; then
        echo ""
        echo "${GREEN}✓ Success! Output saved to: $output_file${NC}"
    else
        echo "${RED}✗ Error during processing!${NC}"
    fi
    
    echo ""
    read -r "dummy?Press Enter to continue..."
}

# Function to convert image format
convert_image_format() {
    show_header
    echo "${GREEN}Image Format Conversion${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    read -r "input_file?Enter input file path: "
    check_file "$input_file" || { sleep 2; return; }

    echo ""
    echo "Convert to:"
    echo "1) PNG"
    echo "2) JPG"
    echo "3) WebP"
    echo "4) GIF"
    echo "5) BMP"
    read -r "format?Enter choice: "

    case $format in
        1) new_ext="png" ;;
        2) new_ext="jpg" ;;
        3) new_ext="webp" ;;
        4) new_ext="gif" ;;
        5) new_ext="bmp" ;;
        *)
            echo "${RED}Invalid choice!${NC}"
            sleep 2
            return
            ;;
    esac

    base="${input_file%.*}"
    output_file="${base}.${new_ext}"

    echo ""
    echo "${YELLOW}Converting...${NC}"
    ffmpeg -i "$input_file" -y "$output_file"

    if [[ $? -eq 0 ]]; then
        echo ""
        echo "${GREEN}✓ Success! Output saved to: $output_file${NC}"
    else
        echo "${RED}✗ Error during conversion!${NC}"
    fi
    
    echo ""
    read -r "dummy?Press Enter to continue..."
}

# Function to crop image
crop_image() {
    show_header
    echo "${GREEN}Image Cropping${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    read -r "input_file?Enter input file path: "
    check_file "$input_file" || { sleep 2; return; }

    echo ""
    echo "Enter crop dimensions:"
    read -r "width?Width: "
    read -r "height?Height: "
    read -r "x?X position (or 'center'): "
    read -r "y?Y position (or 'center'): "

    # Calculate center position if needed
    if [[ "$x" == "center" || "$y" == "center" ]]; then
        x="(in_w-${width})/2"
        y="(in_h-${height})/2"
    fi

    ext="${input_file##*.}"
    base="${input_file%.*}"
    output_file="${base}_cropped.${ext}"

    echo ""
    echo "${YELLOW}Cropping...${NC}"
    ffmpeg -i "$input_file" -vf "crop=${width}:${height}:${x}:${y}" -y "$output_file"

    if [[ $? -eq 0 ]]; then
        echo ""
        echo "${GREEN}✓ Success! Output saved to: $output_file${NC}"
    else
        echo "${RED}✗ Error during cropping!${NC}"
    fi
    
    echo ""
    read -r "dummy?Press Enter to continue..."
}

# Function to compress video
compress_video() {
    show_header
    echo "${GREEN}Video Compression${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    read -r "input_file?Enter input video file path: "
    check_file "$input_file" || { sleep 2; return; }

    echo ""
    echo "Compression presets:"
    echo "1) High Quality (larger file)"
    echo "2) Medium Quality (balanced)"
    echo "3) Low Quality (smaller file)"
    echo "4) Custom target size (MB)"
    read -r "preset?Enter choice: "

    base="${input_file%.*}"
    ext="${input_file##*.}"
    output_file="${base}_compressed.${ext}"

    case $preset in
        1)
            bitrate="8000k"
            ;;
        2)
            bitrate="4000k"
            ;;
        3)
            bitrate="2000k"
            ;;
        4)
            read -r "target_size?Enter target size in MB: "
            # Get video duration
            duration=$(ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=1 "$input_file")
            # Calculate bitrate (target_size * 8192 / duration)
            bitrate=$(echo "scale=0; ($target_size * 8192) / $duration" | bc)
            bitrate="${bitrate}k"
            ;;
        *)
            echo "${RED}Invalid choice!${NC}"
            sleep 2
            return
            ;;
    esac

    echo ""
    echo "${YELLOW}Compressing video...${NC}"
    ffmpeg -i "$input_file" -c:v libx264 -b:v "$bitrate" -maxrate "$bitrate" -bufsize "$((${bitrate%k} * 2))k" -c:a aac -b:a 128k -movflags +faststart -y "$output_file"

    if [[ $? -eq 0 ]]; then
        echo ""
        echo "${GREEN}✓ Success! Output saved to: $output_file${NC}"
        # Show file sizes
        orig_size=$(ls -lh "$input_file" | awk '{print $5}')
        new_size=$(ls -lh "$output_file" | awk '{print $5}')
        echo "Original size: $orig_size"
        echo "Compressed size: $new_size"
    else
        echo "${RED}✗ Error during compression!${NC}"
    fi
    
    echo ""
    read -r "dummy?Press Enter to continue..."
}

# Function to resize video
resize_video() {
    show_header
    echo "${GREEN}Video Resize${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    read -r "input_file?Enter input video file path: "
    check_file "$input_file" || { sleep 2; return; }

    echo ""
    echo "Video resolution presets:"
    echo " 1) 4K (3840x2160)"
    echo " 2) 1440p (2560x1440)"
    echo " 3) 1080p (1920x1080)"
    echo " 4) 720p (1280x720)"
    echo " 5) 480p (854x480)"
    echo " 6) Instagram Square (1080x1080)"
    echo " 7) Instagram Story (1080x1920)"
    echo " 8) TikTok (1080x1920)"
    echo " 9) YouTube Shorts (1080x1920)"
    echo "10) Custom"
    read -r "choice?Enter choice: "

    case $choice in
        1) width=3840; height=2160 ;;
        2) width=2560; height=1440 ;;
        3) width=1920; height=1080 ;;
        4) width=1280; height=720 ;;
        5) width=854; height=480 ;;
        6) width=1080; height=1080 ;;
        7) width=1080; height=1920 ;;
        8) width=1080; height=1920 ;;
        9) width=1080; height=1920 ;;
        10)
            read -r "width?Enter width: "
            read -r "height?Enter height: "
            ;;
        *)
            echo "${RED}Invalid choice!${NC}"
            sleep 2
            return
            ;;
    esac

    base="${input_file%.*}"
    ext="${input_file##*.}"
    output_file="${base}_${width}x${height}.${ext}"

    echo ""
    echo "${YELLOW}Resizing video...${NC}"
    ffmpeg -i "$input_file" -vf "scale=${width}:${height}:force_original_aspect_ratio=decrease,pad=${width}:${height}:(ow-iw)/2:(oh-ih)/2:color=black" -c:a copy -y "$output_file"

    if [[ $? -eq 0 ]]; then
        echo ""
        echo "${GREEN}✓ Success! Output saved to: $output_file${NC}"
    else
        echo "${RED}✗ Error during resizing!${NC}"
    fi
    
    echo ""
    read -r "dummy?Press Enter to continue..."
}

# Function to convert video format
convert_video_format() {
    show_header
    echo "${GREEN}Video Format Conversion${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    read -r "input_file?Enter input video file path: "
    check_file "$input_file" || { sleep 2; return; }

    echo ""
    echo "Convert to:"
    echo "1) MP4"
    echo "2) MOV"
    echo "3) AVI"
    echo "4) MKV"
    echo "5) WebM"
    echo "6) GIF"
    read -r "format?Enter choice: "

    case $format in
        1) new_ext="mp4"; codec="-c:v libx264 -c:a aac" ;;
        2) new_ext="mov"; codec="-c:v libx264 -c:a aac" ;;
        3) new_ext="avi"; codec="-c:v libx264 -c:a mp3" ;;
        4) new_ext="mkv"; codec="-c:v libx264 -c:a aac" ;;
        5) new_ext="webm"; codec="-c:v libvpx-vp9 -c:a libopus" ;;
        6) new_ext="gif"; codec="" ;;
        *)
            echo "${RED}Invalid choice!${NC}"
            sleep 2
            return
            ;;
    esac

    base="${input_file%.*}"
    output_file="${base}.${new_ext}"

    echo ""
    echo "${YELLOW}Converting...${NC}"
    ffmpeg -i "$input_file" $codec -y "$output_file"

    if [[ $? -eq 0 ]]; then
        echo ""
        echo "${GREEN}✓ Success! Output saved to: $output_file${NC}"
    else
        echo "${RED}✗ Error during conversion!${NC}"
    fi
    
    echo ""
    read -r "dummy?Press Enter to continue..."
}

# Function to extract video frame
extract_frame() {
    show_header
    echo "${GREEN}Extract Video Frame${NC}"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    read -r "input_file?Enter input video file path: "
    check_file "$input_file" || { sleep 2; return; }

    echo ""
    read -r "timestamp?Enter timestamp (e.g., 00:00:05 or 5): "

    base="${input_file%.*}"
    output_file="${base}_frame.png"

    echo ""
    echo "${YELLOW}Extracting frame...${NC}"
    ffmpeg -i "$input_file" -ss "$timestamp" -vframes 1 -y "$output_file"

    if [[ $? -eq 0 ]]; then
        echo ""
        echo "${GREEN}✓ Success! Frame saved to: $output_file${NC}"
    else
        echo "${RED}✗ Error during extraction!${NC}"
    fi
    
    echo ""
    read -r "dummy?Press Enter to continue..."
}

# Main menu
main_menu() {
    while true; do
        show_header
        echo "${GREEN}Main Menu${NC}"
        echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
        echo ""
        echo "${YELLOW}Logo Operations:${NC}"
        echo "  1) Resize Logo (platform presets)"
        echo ""
        echo "${YELLOW}Image Operations:${NC}"
        echo "  2) Resize Image (with presets)"
        echo "  3) Convert Image Format"
        echo "  4) Crop Image"
        echo ""
        echo "${YELLOW}Video Operations:${NC}"
        echo "  5) Compress Video"
        echo "  6) Resize Video"
        echo "  7) Convert Video Format"
        echo "  8) Extract Frame from Video"
        echo ""
        echo "  0) Exit"
        echo ""
        read -r "choice?Enter your choice: "

        case $choice in
            1) resize_logo ;;
            2) resize_image_preset ;;
            3) convert_image_format ;;
            4) crop_image ;;
            5) compress_video ;;
            6) resize_video ;;
            7) convert_video_format ;;
            8) extract_frame ;;
            0) 
                echo "${GREEN}Goodbye!${NC}"
                exit 0
                ;;
            *)
                echo "${RED}Invalid choice! Please try again.${NC}"
                sleep 2
                ;;
        esac
    done
}

# Check if ffmpeg is installed
if ! command -v ffmpeg &> /dev/null; then
    echo "${RED}Error: FFmpeg is not installed!${NC}"
    echo "Please install FFmpeg first:"
    echo "  brew install ffmpeg"
    exit 1
fi

# Run main menu
main_menu
