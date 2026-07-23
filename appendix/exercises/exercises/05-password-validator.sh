#!/bin/bash
# ===========================================
# 练习5：密码验证器
# ===========================================

echo "=== 密码验证器 ==="
echo ""

echo -n "请输入密码："
read -s password
echo ""

# -------- 验证函数 --------
validate_password() {
    local pwd=$1
    local errors=0
    
    # 长度检查
    if [ ${#pwd} -lt 8 ]; then
        echo "❌ 密码长度至少8位"
        ((errors++))
    else
        echo "✅ 长度检查通过"
    fi
    
    # 大写字母检查
    if ! echo "$pwd" | grep -q '[A-Z]'; then
        echo "❌ 需要包含大写字母"
        ((errors++))
    else
        echo "✅ 大写字母检查通过"
    fi
    
    # 小写字母检查
    if ! echo "$pwd" | grep -q '[a-z]'; then
        echo "❌ 需要包含小写字母"
        ((errors++))
    else
        echo "✅ 小写字母检查通过"
    fi
    
    # 数字检查
    if ! echo "$pwd" | grep -q '[0-9]'; then
        echo "❌ 需要包含数字"
        ((errors++))
    else
        echo "✅ 数字检查通过"
    fi
    
    return $errors
}

# -------- 执行验证 --------
validate_password "$password"
result=$?

echo ""
if [ $result -eq 0 ]; then
    echo "🎉 密码验证通过！"
else
    echo "⚠️  密码不符合要求，请重新设置"
fi
