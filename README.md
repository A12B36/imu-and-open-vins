# IMU_OPENVINS

Portable ROS 2 Humble IMU + monocular OpenVINS setup.

## Hardware

- LSM6DSOX IMU (Modulino Movement)
- Logitech C270 camera
- UNO Q IMU UDP sender
- Ubuntu 22.04
- ROS 2 Humble
- OpenVINS

## Pipeline

UNO Q IMU -> UDP -> ROS 2 /imu
Camera -> ROS 2 /camera/image_raw
Both topics -> OpenVINS -> visual-inertial odometry

## Important calibration information

See:
- openvins/calibration/imu_calibration.yaml
- openvins/config/kalibr_imu_chain.yaml
- openvins/config/kalibr_imucam_chain.yaml

The stationary gyro bias values are initial measured estimates.
The IMU bridge subtracts these values from gyro readings before
publishing /imu. Raw diagnostic CSV data is retained separately.

Accelerometer bias is not calibrated.
Camera-IMU extrinsics and time offset require physical validation.
Noise parameters are the current configured values, not independently
verified Allan-deviation results.

Do not apply the gyro correction a second time in another pipeline stage.

## Installation

Install Ubuntu 22.04 and ROS 2 Humble first.

Install build tools:

    sudo apt update
    sudo apt install -y python3-colcon-common-extensions \
      python3-rosdep python3-pip git

Initialize rosdep if necessary:

    sudo rosdep init
    rosdep update

Build the IMU bridge:

    ./scripts/build_imu.sh

OpenVINS must be separately cloned and built in a ROS 2 workspace.
The launch script expects its workspace at ~/openvins_ws.
If it is elsewhere, set OPENVINS_WS before running the script.

## Running

Terminal 1: start the IMU bridge:

    ./scripts/run_imu.sh

Terminal 2: start the camera publisher:

    ros2 run <your_camera_package> <your_camera_executable>

The camera must publish /camera/image_raw at the configured
640x360 resolution.

Terminal 3: start OpenVINS:

    ./scripts/run_openvins.sh

## Verify topics

    ros2 topic hz /imu
    ros2 topic hz /camera/image_raw
    ros2 topic list

## IMU UDP interface

The bridge listens on UDP port 5005.
Expected packet format:

    sample_id,mcu_timestamp_us,ax_g,ay_g,az_g,gx_dps,gy_dps,gz_dps

Accelerometer values are converted from g to m/s^2.
Gyroscope values are converted from degrees/s to rad/s and
the measured stationary bias is subtracted.

Raw diagnostic data is written to:

    ~/.ros/imu_raw_diagnostic.csv

## Important

This repository does not include LiDAR or wheel encoder dependencies.
It does not include the UNO Q firmware or camera publisher.
Those must be installed or supplied separately.
