#!/bin/bash
# 脚本功能：在 Move 文件夹执行，自动编译 r300_model_ws 根目录 + 激活环境

# 1. 跳转到工作空间根目录
cd ~/r300_model_ws

# 2. 清理旧编译缓存（可选，避免报错）
rm -rf build devel install

# 3. 执行编译（核心）
echo "开始编译 r300_model_ws ..."
catkin_make

# 4. 激活环境（编译后必须激活）
echo "编译完成，激活环境 ..."
source devel/setup.bash

# 5. 跳回 Move 文件夹（保持操作路径）
cd ~/r300_model_ws/Move

# 6. 提示编译成功
echo "✅ 编译完成！当前路径：$(pwd)，环境已激活。"

