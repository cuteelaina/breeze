#!/bin/bash

# 安装 Python 3.12 及所需依赖
sudo dnf update -y
sudo dnf upgrade -y
sudo dnf install -y git cmake ninja-build gperf ccache dfu-util dtc wget \
    python3.12 python3.12-devel python3.12-pip python3.12-tkinter \
    xz file make gcc gcc-c++ SDL2-devel file-devel openocd

# 创建并进入工作区
mkdir -p breeze-workspace
cd breeze-workspace/

# 使用 Python 3.12 创建虚拟环境
python3.12 -m venv .venv
source .venv/bin/activate

# 确保 pip 为最新版
pip install --upgrade pip

# 安装 west 并初始化 Breeze 项目
pip install west
west init -m https://github.com/RobotPilots-SZU/breeze.git .
west update
source breeze-sdk/zephyr/zephyr-env.sh
west packages pip --install
west sdk install --install-dir breeze-sdk/toolchain --toolchains arm-zephyr-eabi
cp -s breeze/scripts/env.sh env.sh

echo "Breeze 工作区 (Python 3.12) 已在 Fedora 上完成设置！"
