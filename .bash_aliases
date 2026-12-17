alias ll="ls -alFG"

# git aliases
alias gs="git status"
alias ga="git add"
alias gc="git commit"
alias gb="git branch"
alias gco="git checkout"
alias gl="git pull"
alias gp="git push"
alias gr="git remote"
# git log --pretty=(t)format:'' 格式化占位符注解
# git log --pretty='' => git log --pretty=tformat:''
# format 与 tformat 的区别是最后一条是否有换行符，tformat 最后一条有换行符，format 最后一条没有换行符
#
# 提交标识
# %h/%H => (hash) 提交哈希 (H 完整，h 缩写)
# %t/%T => (tree) 树哈希 (T 完整，t 缩写)
# %p/%P => (parent) 父哈希 (P 完整，p 缩写)
#
# 作者与提交者（前缀 %a/%c + 下面的后缀; 其中 a => author, c => committer)
# n/N => (name) 作者/提交者名 (N 遵循 .mailmap)
# e/E=> (email) 作者/提交者邮箱 (E 遵循 .mailmap)
# l/L => (local) 作者/提交者邮箱本地部分 (`@` 之前的部分)
#
# 时间（前缀 %a/%c + 下面的后缀)
# D => (Date) RFC2822 格式
# r => (relative) 相对时间
# t => (timestamp) 时间戳
# i/I => (iso) ISO 8601 格式 (i用空格分隔，I用T分隔)
#     e.g. i => 2026-01-01 12:00:00 +0800
#          I => 2026-01-01T12:00:00+08:00
# s => (short) 简短日期，无时间(YYYY-MM-DD)
# h => (human) 人类可读的日期
#     大致情况：一天内与 ar 基本一样，xx ago
#              同一周内显示 周几 时间
#              一年内显示 周几 日期 时间
#              一年外显示 年月日
# d => (date) 遵循 `--date=` 选项，可通过  `git config set --global log.date <format>` 改变展示行为，默认值 `default`
#     其它支持的值与 `--pretty` 占位符的对应关系：
#         `relative`            =>  %ar
#         `local/default-local` =>  %al
#         `iso/iso8601`         =>  %ai
#         `iso-strict`          =>  %aI
#         `rfc/rfc2822`         =>  %aD
#         `short`               =>  %as
#         `raw/unix`            =>  %at
#         `human`               =>  %ah
#         `format:<format>`/`format-local:<format>`（自定义）
#
# 装饰与消息
# %d/%D => (decorate) 引用名，类似 `--decorate`，d 含括号；仅在有引用名时输出
# %s => (subject) 提交主题
# %b/%B => (body) 提交正文，（B 指原始正文，包含主题）
# %e => (encoding) 编码
# %S => 命令行指定的引用名称，仅 `git log`，基本都是输出: HEAD
#
# 控制符
# %Cred / %Cgreen / %Cblue / %Creset => 设置颜色
# %C(auto) => 按照 Git 的自动着色规则展示
# %C(always) => 强制显示颜色，即使 `--color` 未开启，如 `%C(always, red)`
# %C(<spec>) => 自定义颜色规格
#   <spec> 是一组用空格分隔的颜色列表和属性列表，最多可以包含两个颜色，第一个是前景色，第二个是背景色
#   完整语法：%C([always|auto,] <color1> [<color2>] [<attr>...])
#     normal/default: 无变化，使用终端默认色
#     black/red/green/yellow/blue/magenta/cyan/white: 8 种基本颜色
#     可通过 bright 前缀的到加亮版本，如 brightred
#
#     bold/dim/italic/ul(underline)/blink/reverse/strike: 加粗/暗淡/斜体/下划线/闪烁/反转/隐藏
#   扩展颜色（需要终端支持）
#     256色模式： %C(0-255) => 指定一个颜色索引值
#     24位真彩色：%C(#rrggbb)
#     12位真彩色：%C(#rgb) （24位的简写形式，底层使用的都是 `38;2;r;g;b` 转义序列）
#   判断终端支持与否的快捷方法：
#     256色dui
#     `tput colors` => 256（支持） / 16或8 (仅基础色) / -1或报错（不支持颜色或变量设置异常）
#     `perl -e 'foreach $i (0..255) {print "\x1b[38;5;${i}mhello\x1b[0m "}'; echo` => 输出256个颜色的 hello
#     24位真彩色：
#     `echo $COLORTERM` => `truecolor` / `24bit`
#     在终端发送一个真彩色序列 `printf '\e[38;2;255;123;0mTRUECOLOR\e[0m\n'`，看能否正确解析
#
#
# %n => (newline) 换行
# %% => (percent) 输出字面量 `%`
#
# 在 `%` 后加特定符号可条件性插入空白
# `%+` => 占位符非空时，在前面插入换行
# `%-` => 占位符为空时，删除前面的连续换行
# `% ` => 占位符非空时，在前面插入空格

# --graph，显示图形化提交关系
# --topo-order，按拓扑排序，即父子关系排序

# 按拓扑排序，查看所有分支的提交历史
alias gla="git log --pretty='%C(auto)%h%d%C(reset) %s %C(red)(%ar) %C(cyan)<%an>' --all --graph --topo-order"

# 按拓扑排序，查看本地的提交历史
alias glt="git log --pretty='%C(auto)%h%d%C(reset) %s %C(red)(%ar) %C(cyan)<%an>' --graph --topo-order"

# 按提交时间排序，查看本地的提交历史
alias gll="git log --pretty='%C(auto)%h%d%C(reset) %s %C(red)(%ar) %C(cyan)<%an>'"
