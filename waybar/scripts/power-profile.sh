#!/bin/bash

profile=$(powerprofilesctl get)

case $profile in
    performance)
        icon="🚀"
        tooltip="Modo Desempenho"
        ;;
    balanced)
        icon="⚖️"
        tooltip="Modo Balanceado"
        ;;
    power-saver)
        icon="🔋"
        tooltip="Modo Economia de Energia"
        ;;
    *)
        icon="❓"
        tooltip="Desconhecido: $profile"
        ;;
esac

echo "{\"text\": \"$icon\", \"tooltip\": \"$tooltip\"}"
