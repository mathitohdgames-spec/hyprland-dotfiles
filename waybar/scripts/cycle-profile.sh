#!/bin/bash

current=$(powerprofilesctl get)

case $current in
    performance)
        new="power-saver"
        ;;
    balanced)
        new="performance"
        ;;
    power-saver)
        new="balanced"
        ;;
    *)
        new="balanced" # Fallback
        ;;
esac

powerprofilesctl set $new
