# PowerShell 基础

> 理解 PowerShell 的核心概念：管道、对象、命令结构，以及与传统 Shell 的区别。

## PowerShell 与传统 Shell 的区别

### 传统 Shell（如 Bash）

```bash
# Bash 处理的是文本流
ls -la | grep ".txt" | wc -l
# 输出：42（文本行数）
```

### PowerShell

```powershell
# PowerShell 处理的是对象
Get-ChildItem | Where-Object { $_.Extension -eq ".txt" } | Measure-Object
# 输出：Count : 42（对象属性）
```

### 关键区别

| 特性 | Bash | PowerShell |
| ------ | ------ | ------------ |
| 数据处理 | 文本流 | 对象 |
| 命令格式 | `命令 选项 参数` | `Verb-Noun 参数` |
| 输出格式 | 纯文本 | .NET 对象 |
| 管道传输 | 文本字符串 | 对象 |
| 错误处理 | 退出码 | 异常和错误记录 |

## PowerShell 命令结构

### Cmdlet 格式

PowerShell 命令遵循 `Verb-Noun` 命名约定：

```powershell
# 常见动词
Get-      # 获取
Set-      # 设置
New-      # 创建
Remove-   # 删除
Start-    # 启动
Stop-     # 停止

# 示例
Get-Process           # 获取进程
Set-Location          # 设置位置（切换目录）
New-Item              # 创建项目
Remove-Item           # 删除项目
```

### 参数格式

```powershell
# 全名参数
Get-ChildItem -Path "C:\" -Recurse

# 简写参数（只要不冲突）
Get-ChildItem -Pa "C:\" -Re

# 位置参数（按顺序）
Get-ChildItem "C:\"

# 开关参数
Get-ChildItem -Force
```

## 管道操作

### 基本管道

```powershell
# 获取进程并按 CPU 使用率排序
Get-Process | Sort-Object CPU -Descending | Select-Object -First 10

# 获取文件并筛选
Get-ChildItem -Recurse -Filter "*.txt" | Select-Object FullName, Length
```

### 管道中的对象

```powershell
# 查看管道中的对象类型
Get-Process | Get-Member

# 查看对象属性
Get-Process | Select-Object -First 1 | Format-List *

# 访问对象属性
(Get-Process -Name "chrome").Id
```

## 常用 Cmdlet

### 文件和目录

```powershell
# 获取目录内容
Get-ChildItem                    # 列出当前目录
Get-ChildItem -Path "C:\"        # 列出指定目录
Get-ChildItem -Recurse           # 递归列出
Get-ChildItem -Force             # 包含隐藏文件

# 创建项目
New-Item -ItemType Directory -Path "new-folder"
New-Item -ItemType File -Path "new-file.txt"

# 复制项目
Copy-Item -Path "source.txt" -Destination "dest.txt"
Copy-Item -Path "folder" -Destination "backup" -Recurse

# 移动/重命名
Move-Item -Path "old.txt" -Destination "new.txt"

# 删除项目
Remove-Item -Path "file.txt"
Remove-Item -Path "folder" -Recurse -Force
```

### 文本处理

```powershell
# 读取文件
Get-Content "file.txt"
Get-Content "file.txt" -First 10          # 读取前10行
Get-Content "file.txt" -Last 10           # 读取后10行

# 写入文件
Set-Content -Path "file.txt" -Value "Hello World"
Add-Content -Path "file.txt" -Value "New line"

# 搜索文本
Select-String -Path "file.txt" -Pattern "search"
Select-String -Path "*.txt" -Pattern "search" -Recurse

# 替换文本
(Get-Content "file.txt") -replace "old", "new" | Set-Content "file.txt"
```

### 进程管理

```powershell
# 获取进程
Get-Process
Get-Process -Name "chrome"
Get-Process -Id 1234

# 启动进程
Start-Process "notepad.exe"
Start-Process "https://google.com"       # 打开浏览器

# 停止进程
Stop-Process -Name "notepad" -Force
Stop-Process -Id 1234 -Force
```

### 服务管理

```powershell
# 获取服务
Get-Service
Get-Service -Name "wuauserv"

# 启动/停止服务
Start-Service -Name "wuauserv"
Stop-Service -Name "wuauserv"

# 重启服务
Restart-Service -Name "wuauserv"
```

## 变量和数据类型

### 变量

```powershell
# 赋值
$name = "John"
$age = 30
$pi = 3.14159
$isStudent = $true

# 使用变量
Write-Host "Hello, $name"
Write-Host "Age: $age"
```

### 数组

```powershell
# 创建数组
$fruits = @("apple", "banana", "cherry")
$numbers = @(1, 2, 3, 4, 5)

# 访问元素
$fruits[0]           # apple
$fruits[-1]          # cherry

# 添加元素
$fruits += "orange"

# 遍历数组
foreach ($fruit in $fruits) {
    Write-Host $fruit
}
```

### 哈希表

```powershell
# 创建哈希表
$person = @{
    Name = "John"
    Age = 30
    City = "New York"
}

# 访问元素
$person.Name
$person["Age"]

# 添加元素
$person.Email = "john@example.com"

# 遍历哈希表
foreach ($key in $person.Keys) {
    Write-Host "$key : $($person[$key])"
}
```

## 条件语句

### if/else

```powershell
$age = 18

if ($age -ge 18) {
    Write-Host "Adult"
} elseif ($age -ge 13) {
    Write-Host "Teenager"
} else {
    Write-Host "Child"
}
```

### 比较运算符

```powershell
# 数字比较
-eq     # 等于
-ne     # 不等于
-gt     # 大于
-ge     # 大于等于
-lt     # 小于
-le     # 小于等于

# 字符串比较
-ceq    # 区分大小写等于
-cne    # 区分大小写不等于
-like   # 通配符匹配
-match  # 正则表达式匹配

# 逻辑运算符
-and    # 逻辑与
-or     # 逻辑或
-not    # 逻辑非
!       # 逻辑非（简写）
```

### switch

```powershell
$color = "red"

switch ($color) {
    "red" { Write-Host "Stop" }
    "yellow" { Write-Host "Caution" }
    "green" { Write-Host "Go" }
    default { Write-Host "Unknown" }
}
```

## 循环

### for 循环

```powershell
for ($i = 0; $i -lt 10; $i++) {
    Write-Host $i
}
```

### foreach 循环

```powershell
$fruits = @("apple", "banana", "cherry")

foreach ($fruit in $fruits) {
    Write-Host $fruit
}
```

### while 循环

```powershell
$count = 0

while ($count -lt 5) {
    Write-Host $count
    $count++
}
```

### do/until 循环

```powershell
$count = 0

do {
    Write-Host $count
    $count++
} until ($count -ge 5)
```

## 函数

### 基本函数

```powershell
function Say-Hello {
    Write-Host "Hello, World!"
}

# 调用函数
Say-Hello
```

### 带参数的函数

```powershell
function Say-Hello($name) {
    Write-Host "Hello, $name!"
}

# 调用函数
Say-Hello "John"
```

### 带返回值的函数

```powershell
function Add-Numbers($a, $b) {
    return $a + $b
}

# 调用函数
$result = Add-Numbers 5 3
Write-Host $result    # 8
```

### 高级函数

```powershell
function Get-FileInfo {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory=$true)]
        [string]$Path,
        
        [Parameter(Mandatory=$false)]
        [switch]$Recurse
    )
    
    process {
        Get-ChildItem -Path $Path -Recurse:$Recurse
    }
}

# 调用函数
Get-FileInfo -Path "C:\" -Recurse
```

## 错误处理

### try/catch

```powershell
try {
    Get-Content "nonexistent.txt"
} catch {
    Write-Host "Error: $_"
}
```

### finally

```powershell
try {
    # 可能出错的代码
} catch {
    # 错误处理
} finally {
    # 无论如何都会执行
}
```

## 下一步

完成后，可以继续探索 [PowerShell 官方文档](https://learn.microsoft.com/zh-cn/powershell/) 学习更多常用 Cmdlet。

---

*最后更新：2026年7月23日*
