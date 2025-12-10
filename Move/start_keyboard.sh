#!/bin/bash
# 激活环境（与底盘一致）
source /opt/ros/melodic/setup.bash
source ~/amovcar_old/devel/setup.bash
source ~/r300_model_ws/devel/setup.bash
# 启动官方键盘控制节点
rosrun teleop_twist_keyboard teleop_twist_keyboard.py

