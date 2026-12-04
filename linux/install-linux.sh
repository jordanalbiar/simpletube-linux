#!/bin/bash
# One step SimpleTube 1.0.1 install for Linux.
# Download this script, open a terminal in the same folder, run:
#   bash install-linux.sh
# It downloads all 5 parts, joins them, checks the file,
# and makes it runnable.
set -e
BASE="https://github.com/jordanalbiar/simpletube-linux/raw/main/linux"
for i in 00 01 02 03 04; do
  echo "Downloading part $i..."
  curl -fSL --max-time 300 -o "SimpleTube-1.0.1-x86_64.AppImage.part-$i" "$BASE/SimpleTube-1.0.1-x86_64.AppImage.part-$i"
done
echo "Joining parts..."
cat SimpleTube-1.0.1-x86_64.AppImage.part-00 SimpleTube-1.0.1-x86_64.AppImage.part-01 SimpleTube-1.0.1-x86_64.AppImage.part-02 SimpleTube-1.0.1-x86_64.AppImage.part-03 SimpleTube-1.0.1-x86_64.AppImage.part-04 > SimpleTube-1.0.1-x86_64.AppImage
echo "Checking the file..."
echo "fa18187be446d853d15152b9d090ebf7  SimpleTube-1.0.1-x86_64.AppImage" | md5sum -c -
chmod +x SimpleTube-1.0.1-x86_64.AppImage
echo "Done. Double click SimpleTube-1.0.1-x86_64.AppImage to run it."
