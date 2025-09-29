#!/bin/bash
SERVER_DIR="$(cd "$(dirname "$0")/.." && pwd)/server"
WORKSHOP_DIR="$SERVER_DIR/game/csgo/maps/workshop"
mkdir -p "$WORKSHOP_DIR"

maps=(3074998547 3074998548 3074998546 3075807032 3071538919)
for id in "${maps[@]}"; do
    /opt/steamcmd/steamcmd.sh +force_install_dir "$SERVER_DIR" +login anonymous +workshop_download_item 730 $id validate +quit
done

find "$SERVER_DIR/steamapps/workshop/content/730" -name '*.bsp' -exec cp {} "$WORKSHOP_DIR" \;