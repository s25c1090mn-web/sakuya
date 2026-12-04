#!/bin/bash
# SPDX-FileCopyrightText: 2026 Sakuya Fukui
# SPDX-License-Identifier: BSD-3-Clause
ng () {
        echo ${1}行目のテスト失敗
        res=1
}
res=0
out=$(printf "1 2 3\n1 2 3\n1" |./lsm)
[ "${out}" = "1.0 0.0" ] || ng "$LINENO"
[ "${res}" = 0 ] && echo OK
out=$(printf "1 2 \n1 2 3\n1" |./lsm)
[ "$status" = 1 ]      || ng "$LINENO" 
[ "${out}" = "x,yの個数が一致しません" ] || ng "$LINENO" 
out=$(printf "1 2\n1 \n1" |./lsm)
[ "$status" = 1 ]      || ng "$LINENO" 
[ "${out}" = "xとyは2組以上入力してください" ] || ng "$LINENO" 
out=$(printf "1 \n1 \n1" |./lsm)
[ "$status" = 1 ]      || ng "$LINENO" 
[ "${out}" = "xとyの個数を一致させ、2組以上入力してください" ] || ng "$LINENO" 
out=$(echo あ |./lsm)           
[ "$?" = 1 ]      || ng "$LINENO" 
[ "${out}" = "数字を入力してください" ] || ng "$LINENO" 
out=$(echo a |./lsm)          
[ "$?" = 1 ]      || ng "$LINENO" 
[ "${out}" = "数字を入力してください" ] || ng "$LINENO"
out=$(echo |./lsm)           
[ "$?" = 1 ]      || ng "$LINENO" 
[ "${out}" = "数字を入力してください" ] || ng "$LINENO" 
[ "${res}" = 0 ] && echo OK
exit $res
