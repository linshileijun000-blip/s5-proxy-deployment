#!/bin/bash

# 检查是否安装了必要的工具
if ! command -v s5proxy &> /dev/null
then
    echo "未找到s5proxy工具，请先安装。"
    exit 1
fi

# 配置S5代理
echo "正在配置S5代理..."
s5proxy --config /etc/s5proxy/config.json

# 启动S5代理
echo "正在启动S5代理..."
s5proxy --start

echo "S5代理部署完成！"