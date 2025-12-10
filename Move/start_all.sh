#!/bin/bash
# 终端1：启动Master（后台运行）
source /opt/ros/melodic/setup.bash
roscore &
sleep 3  # 等待Master启动

# 终端2：启动底盘（需新开终端执行，这里仅提示）
echo "请新开终端执行：./start_chassis.sh"

# 终端3：启动键盘（需新开终端执行，这里仅提示）
echo "请再开终端执行：./start_keyboard.sh"

