#!/bin/sh

matugen image "$(shuf -n 1 -e ~/Nextcloud/Wallpapers/*)" --opacity 0.5 -t scheme-rainbow --source-color-index 0 --show-colors "$@"
