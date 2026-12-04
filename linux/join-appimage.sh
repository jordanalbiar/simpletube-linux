#!/bin/bash
# Put the SimpleTube 1.0.1 AppImage back together.
# Run this in the same folder as the part files.
cat SimpleTube-1.0.1-x86_64.AppImage.part-00 SimpleTube-1.0.1-x86_64.AppImage.part-01 SimpleTube-1.0.1-x86_64.AppImage.part-02 SimpleTube-1.0.1-x86_64.AppImage.part-03 SimpleTube-1.0.1-x86_64.AppImage.part-04 > SimpleTube-1.0.1-x86_64.AppImage
echo "Checking the file..."
echo "fa18187be446d853d15152b9d090ebf7  SimpleTube-1.0.1-x86_64.AppImage" | md5sum -c -
chmod +x SimpleTube-1.0.1-x86_64.AppImage
echo "Done. Double click SimpleTube-1.0.1-x86_64.AppImage to run it."
