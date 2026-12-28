#!/system/bin/sh
# TWRP only accepts one fixed CPU temp path. MTK thermal zones are created
# dynamically by thermal_monitor.ko, so pick the CPU zone by its type at boot.
zone=""
for z in /sys/class/thermal/thermal_zone*; do
    [ -r "$z/type" ] || continue
    read -r type < "$z/type" 2>/dev/null
    case "$type" in
        *[Cc][Pp][Uu]*) zone="$z/temp"; break ;;
    esac
done
[ -n "$zone" ] || zone=/sys/class/power_supply/battery/temp
ln -sf "$zone" /tmp/cpu_temp
touch /tmp/cpu_temp_ready
