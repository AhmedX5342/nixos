#!/usr/bin/env bash

dir="$HOME/.config/rofi/bluetooth"
theme="$dir/style-1.rasi"

divider="──────────────"
back="󰁍 Back"

power_on() {
    bluetoothctl show | grep -q "Powered: yes"
}

device_connected() {
    bluetoothctl info "$1" | grep -q "Connected: yes"
}

device_paired() {
    bluetoothctl info "$1" | grep -q "Paired: yes"
}

device_trusted() {
    bluetoothctl info "$1" | grep -q "Trusted: yes"
}

get_status() {
    if power_on; then
        echo "Bluetooth is powered on"
    else
        echo "Bluetooth is powered off"
    fi
}

device_menu() {
    local mac="$1"
    local name="$2"
    local connected paired trusted chosen

    while true; do
        if device_connected "$mac"; then
            connected="󰂯 Disconnect"
        else
            connected="󰂲 Connect"
        fi

        if device_paired "$mac"; then
            paired="󰂱 Remove pairing"
        else
            paired="󰂳 Pair"
        fi

        if device_trusted "$mac"; then
            trusted="󰗹 Untrust"
        else
            trusted="󰗺 Trust"
        fi

        chosen=$(printf '%s\n' \
            "$connected" "$paired" "$trusted" "$divider" "$back" |
            rofi -dmenu -i -p "$name" -theme "$theme") || return

        case "$chosen" in
            "$connected")
                if device_connected "$mac"; then
                    bluetoothctl disconnect "$mac"
                else
                    bluetoothctl connect "$mac"
                fi
                ;;
            "$paired")
                if device_paired "$mac"; then
                    bluetoothctl remove "$mac"
                    return
                else
                    bluetoothctl pair "$mac"
                fi
                ;;
            "$trusted")
                if device_trusted "$mac"; then
                    bluetoothctl untrust "$mac"
                else
                    bluetoothctl trust "$mac"
                fi
                ;;
            "$back"|"")
                return
                ;;
        esac
    done
}

show_menu() {
    if ! power_on; then
        chosen=$(printf '%s\n' "󰂯 Turn Bluetooth On" |
            rofi -dmenu -i -p "Bluetooth" -theme "$theme")

        if [[ "$chosen" == "󰂯 Turn Bluetooth On" ]]; then
            bluetoothctl power on
            show_menu
        fi
        return
    fi

    # Scan for nearby devices before opening the menu.
    bluetoothctl --timeout 10 scan on >/dev/null 2>&1

    local -a names=()
    local -a macs=()
    local line mac name chosen
    local -A seen=()

    while IFS= read -r line; do
        [[ "$line" == Device\ * ]] || continue

        mac=$(awk '{print $2}' <<< "$line")
        name=$(cut -d ' ' -f 3- <<< "$line")

        [[ -n "$mac" && -n "$name" ]] || continue

        # Give duplicate names unique internal identifiers.
        local display="$name"
        if [[ -n "${seen[$name]+x}" ]]; then
            display="$name (${#names[@]})"
        fi

        seen["$name"]=1
        names+=("$display")
        macs+=("$mac")
    done < <(bluetoothctl devices)

    local options="󰂯 Turn Bluetooth Off\n󰑐 Scan Again\n$divider\n"

    if (( ${#names[@]} == 0 )); then
        options+="No devices found\n"
    else
        for name in "${names[@]}"; do
            options+="$name\n"
        done
    fi

    chosen=$(printf '%b' "$options" |
        rofi -dmenu -i -p "Bluetooth" \
            -mesg "$(get_status)" -theme "$theme") || return

    case "$chosen" in
        "󰂯 Turn Bluetooth Off")
            bluetoothctl power off
            return
            ;;
        "󰑐 Scan Again")
            show_menu
            return
            ;;
        ""|"$divider"|"No devices found")
            return
            ;;
    esac

    for i in "${!names[@]}"; do
        if [[ "$chosen" == "${names[$i]}" ]]; then
            device_menu "${macs[$i]}" "${names[$i]}"
            show_menu
            return
        fi
    done
}

show_menu
