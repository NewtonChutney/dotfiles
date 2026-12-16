#!/bin/sh
# PWM fan controller for Raspberry Pi 4 (Waveshare PI4-FAN-PWM on GPIO12/PWM0).
# Curve with hysteresis deadband (temp in millidegrees):
#   <38000        -> 0%  (fan off)
#   38000-39999   -> deadband: hold previous state (off stays off until >=40)
#   40000-44999   -> 40%
#   45000-54999   -> 60%
#   55000-59999   -> 80%
#   >=60000       -> 100%
# Sensor failure -> 60% fail-safe duty. Run via systemd with Restart=always.
set -eu

CHIP=/sys/class/pwm/pwmchip0
PWM=$CHIP/pwm0
PERIOD=40000   # ns -> 25 kHz
DUTY_FILE=/run/pwm-fan-duty

# export PWM channel if needed
if [ ! -d "$PWM" ]; then
    echo 0 > "$CHIP/export" 2>/dev/null || true
    sleep 0.3
fi
[ -d "$PWM" ] || { echo "pwm0 not available" >&2; exit 1; }

# Set period whenever it differs (after export, period exists as 0 — duty
# writes fail while period=0, so this must run every start, not just first).
if [ "$(cat "$PWM/period" 2>/dev/null || echo 0)" != "$PERIOD" ]; then
    echo 0 > "$PWM/enable" 2>/dev/null || true
    echo "$PERIOD" > "$PWM/period"
fi

cur_duty=-1
[ -f "$DUTY_FILE" ] && cur_duty=$(cat "$DUTY_FILE")

set_duty() {
    pct=$1
    ns=$(( PERIOD * pct / 100 ))
    cur=$(cat "$PWM/duty_cycle" 2>/dev/null || echo 0)
    if [ "$cur" != "$ns" ]; then
        # PWM needs disable to change duty on some kernels; safe sequence
        if [ "$ns" -eq 0 ]; then
            echo 0 > "$PWM/enable" 2>/dev/null || true
            echo 0 > "$PWM/duty_cycle"
        else
            echo "$ns" > "$PWM/duty_cycle" 2>/dev/null || { echo 0 > "$PWM/enable"; echo "$ns" > "$PWM/duty_cycle"; }
            echo 1 > "$PWM/enable"
        fi
    fi
    cur_duty=$pct
    echo "$pct" > "$DUTY_FILE"
}

echo "pwm-fan: controller started (period ${PERIOD}ns)"

while true; do
    if temp=$(cat /sys/class/thermal/thermal_zone0/temp 2>/dev/null) && [ -n "$temp" ]; then
        if   [ "$temp" -lt 38000 ]; then pct=0
        elif [ "$temp" -lt 40000 ]; then pct=$cur_duty   # deadband: hold
        elif [ "$temp" -lt 45000 ]; then pct=40
        elif [ "$temp" -lt 55000 ]; then pct=60
        elif [ "$temp" -lt 60000 ]; then pct=80
        else pct=100
        fi
        [ "$pct" -lt 0 ] && pct=0
    else
        pct=60   # sensor failure: safe middle speed
    fi
    set_duty "$pct"
    sleep 5
done
