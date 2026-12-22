#!/bin/bash -xv
# SPDX-FileCopyrightText: 2026 komatuzaki
# SPDX-License-Identifier: BSD-3-Clause

ng () {
    echo "NG at Line $1"
    res=1
}

res=0

# 正常系テスト: HH:MM の合計
out=$(printf "1:30\n0:45\n2:15\n" | ./sumtime)
[ "${out}" = "4:30" ] || ng "$LINENO"

# 正常系テスト: HH:MM:SS の合計
out=$(printf "0:59:30\n1:00:45\n" | ./sumtime)
[ "${out}" = "2:00:15" ] || ng "$LINENO"

# 正常系テスト: 空行混在
out=$(printf "1:00\n\n0:30\n" | ./sumtime)
[ "${out}" = "1:30" ] || ng "$LINENO"

# 正常系テスト: 空入力
out=$(printf "" | ./sumtime)
[ "${out}" = "0:00" ] || ng "$LINENO"

# 異常系テスト: 文字列
echo "abc" | ./sumtime
[ "$?" = 1 ] || ng "$LINENO"

# 異常系テスト: 分が60以上
echo "1:60" | ./sumtime
[ "$?" = 1 ] || ng "$LINENO"

# 異常系テスト: 負の数
echo "-1:30" | ./sumtime
[ "$?" = 1 ] || ng "$LINENO"

# 異常系テスト: 形式不正
echo "1:2:3:4" | ./sumtime
[ "$?" = 1 ] || ng "$LINENO"

[ "${res}" = 0 ] && echo "OK"
exit $res
