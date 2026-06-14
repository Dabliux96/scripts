#!/bin/bash

my_cpu=$(uname -m)
tor_domain=$'https://www.torproject.org/'
tor_version=$(curl -s https://www.torproject.org/download/ | grep -o -E -m 1 "dist/torbrowser/([^/]+)/tor-browser-linux-$my_cpu-([^/]+).tar.xz")

tor_download_link=$tor_domain$tor_version

mkdir -p "$HOME/tor"

tor_folder=$"$HOME/tor"


wget -nc -P "$tor_folder" $tor_download_link

download_file=$(echo $tor_version | grep -o -P "tor-browser.*")

tar -xf "$tor_folder/$download_file" -C "$tor_folder"

echo -e  "-------\n\n\n\nTor extracted in $tor_folder/tor-browser"
