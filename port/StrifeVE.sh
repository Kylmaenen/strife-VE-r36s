#!/bin/bash

XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}
if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source "$controlfolder/control.txt"
source "$controlfolder/device_info.txt"

get_controls

GAMEDIR="/$directory/ports/strifeve"
LOGFILE="$GAMEDIR/strife-ve.log"

cd "$GAMEDIR" || exit 1

export HOME="$GAMEDIR/home"
export XDG_CONFIG_HOME="$GAMEDIR/conf"
export XDG_DATA_HOME="$GAMEDIR/data"
mkdir -p "$HOME" "$XDG_CONFIG_HOME" "$XDG_DATA_HOME"

export SDL_VIDEODRIVER=kmsdrm
export SDL_RENDER_DRIVER=software
export SDL_AUDIODRIVER=alsa
export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"
export LD_LIBRARY_PATH="$GAMEDIR/libs.${DEVICE_ARCH}:$GAMEDIR/libs.aarch64:$LD_LIBRARY_PATH"

if [ ! -f "$GAMEDIR/strife1.wad" ] || [ ! -f "$GAMEDIR/SVE.wad" ]; then
  echo "Missing Strife VE data files. Copy strife1.wad, SVE.wad, voices.wad, strife-music.cfg and music/ into $GAMEDIR" > "$LOGFILE"
  exit 1
fi

$GPTOKEYB2 "strife-ve.${DEVICE_ARCH}" -c "$GAMEDIR/strife-ve.gptk" &

./strife-ve.${DEVICE_ARCH} \
  -iwad "$GAMEDIR/strife1.wad" \
  -config "$GAMEDIR/strife.cfg" \
  -extraconfig "$GAMEDIR/chocolate-strife.cfg" \
  -skipmovies \
  > "$LOGFILE" 2>&1

pm_finish
