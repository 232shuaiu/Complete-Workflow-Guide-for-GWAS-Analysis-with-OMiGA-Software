
echo "export OMIGA_PATH=\"/path/of/omiga/bin\"" >> ~/.bashrc
# 指定 OMIGA_PATH 并写入环境变量
echo "export PATH=\"\$OMIGA_PATH:\$PATH\"" >> ~/.bashrc
# 将 OMIGA_PATH 追加至 PATH
source ~/.bashrc # 激活环境变量
echo "OMIGA_PATH: $OMIGA_PATH" # 验证环境变量是否生效
chmod +x $OMIGA_PATH/omiga # 设置 omiga 的可执行权限