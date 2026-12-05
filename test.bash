#!/bin/bash
# SPDX-FileCopyrightText: 2026 Sakuya Fukui
# SPDX-License-Identifier: BSD-3-Clause
ng () {
        echo ${1}行目のテスト失敗
        res=1
}
res=0
status=0
status=$?
out=$(printf "1 2 3\n1 2 3\n1" |./lsm)
[ "${out}" = "1.0 0.0" ] || ng "$LINENO"
[ "${res}" = 0 ] && echo OK
out=$(printf "1 2 \n1 2 3\n1" |./lsm)
status=$?
[ "$status" = 1 ] || ng "$LINENO" 
[ "${out}" = "" ] || ng "$LINENO" 
out=$(printf "1 2 \n1 \n1" |./lsm)
status=$?
[ "$status" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO" 
out=$(printf "1 2 3 \n1 2 3 \n0" |./lsm)
status=$?
[ "$status" = 1 ] || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"
out=$(printf "1 \n1 \n1" |./lsm)
status=$?
[ "$status" = 1 ] || ng "$LINENO" 
[ "${out}" = "" ] || ng "$LINENO" 
out=$(echo あ |./lsm) 
status=$?
[ "$status" = 1 ]  || ng "$LINENO" 
[ "${out}" = "" ] || ng "$LINENO" 
out=$(echo a |./lsm)          
status=$?
[ "$status" = 1 ] || ng "$LINENO" 
[ "${out}" = "" ] || ng "$LINENO"
out=$(echo |./lsm)           
status=$?
[ "$status" = 1 ] || ng "$LINENO" 
[ "${out}" = "" ] || ng "$LINENO" 
exit $res
