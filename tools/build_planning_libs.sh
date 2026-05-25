#!/usr/bin/env bash
set -euo pipefail

set +u
source /opt/ros/humble/setup.bash
set -u

colcon build --base-paths src --parallel-workers 1 --packages-select \
  quadrotor_msgs bspline plan_env path_searching active_perception bspline_opt poly_traj traj_utils \
  --cmake-args -DCMAKE_BUILD_TYPE=Release
