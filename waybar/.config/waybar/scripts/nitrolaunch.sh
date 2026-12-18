#!/bin/bash

killall -q waybar || true
sleep 0.2
exec waybar


