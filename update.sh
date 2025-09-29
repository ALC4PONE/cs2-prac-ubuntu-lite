#!/bin/bash
cd /home/steam/cs2-prac-ubuntu
sudo systemctl stop cs2-prac-server
/opt/steamcmd/steamcmd.sh +force_install_dir ./server +login anonymous +app_update 730 validate +quit
sudo systemctl start cs2-prac-server