#!/bin/bash
# SPDX-FileCopyrightText: 2026 Sakuya Fukui
# SPDX-License-Identifier: BSD-3-Clause
ng () {
        echo ${1}行目のテスト失敗
        res=1
}
res=0
status=0
out=$(echo -e "1 2 3\n1 2 3\n1"|./lsm)
status=$?
[ "$status" = 0 ] || ng "$LINENO" 
[ "${out}" = "1.0 0.0" ] || ng "$LINENO"
out=$(echo -e "1 2 \n1 2 3\n0" |./lsm)
status=$?
[ "$status" = 1 ] || ng "$LINENO" 
[ "${out}" = "" ] || ng "$LINENO" 
err=$(printf '1 2 \n1 2 3\n0\n' | ./lsm 2>&1 >/dev/null)
status=$?
[ "$status" = 1 ] || ng "$LINENO" 
[ "$err" = "xとyの個数が一致しません" ] || ng "$LINENO" 
out=$(echo -e "1 \n1 \n1" |./lsm)
status=$?
[ "$status" = 1 ] || ng "$LINENO" 
[ "${out}" = "" ] || ng "$LINENO" 
err=$(printf '1 \n1 \n1' | ./lsm 2>&1 >/dev/null)  
status=$?
[ "$status" = 1 ] || ng "$LINENO" 
[ "$err" = "xとyは2組以上入力してください" ] || ng "$LINENO" 
out=$(echo -e "1 2 3 \n1 2 3 \n0" |./lsm)
status=$?
[ "$status" = 1 ] || ng "$LINENO" 
[ "${out}" = "" ] || ng "$LINENO" 
err=$(printf '1 2 3\n1 2 3\n0' | ./lsm 2>&1 >/dev/null)  
status=$?
[ "$status" = 1 ] || ng "$LINENO" 
[ "$err" = "次数は1以上の整数で入力してください" ] || ng "$LINENO" 
out=$(echo -e "あ" |./lsm)
status=$? 
[ "$status" = 1 ] || ng "$LINENO" 
[ "${out}" = "" ] || ng "$LINENO" 
err=$(printf 'あ' | ./lsm 2>&1 >/dev/null)
status=$?
[ "$status" = 1 ] || ng "$LINENO" 
[ "$err" = "数字を入力してください" ] || ng "$LINENO" 
out=$(echo -e "a" |./lsm) 
status=$?
[ "$status" = 1 ] || ng "$LINENO" 
[ "${out}" = "" ] || ng "$LINENO"    
err=$(printf 'a' | ./lsm 2>&1 >/dev/null)      
status=$?
[ "$status" = 1 ] || ng "$LINENO" 
[ "$err" = "数字を入力してください" ] || ng "$LINENO" 
out=$(echo -e "" |./lsm) 
status=$? 
[ "$status" = 1 ] || ng "$LINENO" 
[ "${out}" = "" ] || ng "$LINENO"     
err=$(printf ''| ./lsm 2>&1 >/dev/null)    
status=$?
[ "$status" = 1 ] || ng "$LINENO" 
[ "$err" = "xとyは2組以上で次数も入力してください" ] || ng "$LINENO" 
[ "${res}" = 0 ] && echo OK
exit $res
