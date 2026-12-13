#!/usr/bin/env bash
set -e

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OV_WS="${OPENVINS_WS:-$HOME/openvins_ws}"

source /opt/ros/humble/setup.bash
source "$OV_WS/install/setup.bash"

ros2 launch ov_msckf subscribe.launch.py \
  config:=rpng_plane \
  config_path:="$ROOT/openvins/config/estimator_config.yaml" \
  use_stereo:=false \
  max_cameras:=1 \
  rviz_enable:=true \
  verbosity:=INFO
