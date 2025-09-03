#!/bin/bash

# 测试S5代理部署脚本

echo "开始测试部署脚本..."

# 检查脚本是否存在
if [ ! -f ./deploy.sh ]; then
    echo "部署脚本不存在，测试失败。"
    exit 1
fi

# 模拟运行部署脚本
bash ./deploy.sh
if [ $? -ne 0 ]; then
    echo "部署脚本运行失败，测试未通过。"
    exit 1
fi

echo "部署脚本测试通过！"