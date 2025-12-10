#!/bin/bash
# 激活环境（仅为依赖库加载，不影响节点执行）
source ~/amovcar_old/devel/setup.bash
source /opt/ros/melodic/setup.bash
source ~/r300_model_ws/devel/setup.bash

# 核心：直接执行 scout_base_node 的绝对路径，带上所有参数
/home/amov/amovcar_old/devel/.private/scout_base/lib/scout_base/scout_base_node \
  __name:=scout_base_node \
  _base_frame:=base_link \
  _is_scout_mini:=False \
  _odom_frame:=odom \
  _odom_pub:=True \
  _odom_topic_name:=odom_scout \
  _port_name:=can0 \
  _simulated_robot:=False

