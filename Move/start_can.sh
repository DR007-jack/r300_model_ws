#!/bin/bash
# 配置 CAN0 总线（Scout 底盘默认 500k 波特率）
sudo ip link set can0 down
sudo ip link set can0 type can bitrate 500000
sudo ip link set can0 up
sudo ip link set can0 txqueuelen 1000
# 验证 CAN0 状态
ip link show can0
echo -e "\033[32m✅ CAN0 配置完成！状态为 UP 即可正常通信\033[0m"

