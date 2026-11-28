# 修改管理地址 
CONFIG_GEN="package/base-files/files/bin/config_generate"
if [ -f "$CONFIG_GEN" ]; then
    sed -i 's/192.168.1.1/192.168.2.250/g' "$CONFIG_GEN"
    echo "管理地址修改成功: $CONFIG_GEN"
else
    echo "警告: 未找到 config_generate 文件，IP 可能未修改"
fi

# 修改密码/主机名
mkdir -p files/etc/uci-defaults
cat <<EOF > files/etc/uci-defaults/99-set-root-password

# 修改root密码
echo -ne "Xiang!%1688@\nXiang!%1688@" > /tmp/root_password.txt
passwd root < /tmp/root_password.txt
rm -f /tmp/root_password.txt

# 修改主机名
uci set system.@system[0].hostname='ImmortalWrt'
uci commit system
exit 0
EOF
chmod +x files/etc/uci-defaults/99-set-root-password
