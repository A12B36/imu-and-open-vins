#!/usr/bin/env bash
set -e

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source /opt/ros/humble/setup.bash

cd "$ROOT/imu/ros2_ws"
colcon build --symlink-install

echo "IMU bridge build complete."
