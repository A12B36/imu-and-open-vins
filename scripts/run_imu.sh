#!/usr/bin/env bash
set -e

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

source /opt/ros/humble/setup.bash
source "$ROOT/imu/ros2_ws/install/setup.bash"

ros2 run uno_q_imu_bridge imu_udp_node
