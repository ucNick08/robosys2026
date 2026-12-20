#!/bin/bash
# SPDX-FileCopyrightText: 2026 Chikato Onodera
# SPDX-License-Identifier: BSD-3-Clause

ng () {
        echo ${1}行目のテスト失敗
        res=1
}

res=0

### NORMAL INPUT ###
out=$(printf 'Hello 123\nabc\n' | ./text_find lines)
[ "$?" = 0 ]     || ng "$LINENO"
[ "${out}" = 2 ] || ng "$LINENO"

out=$(printf 'Hello 123\nabc\n' | ./text_find chars)
[ "$?" = 0 ]      || ng "$LINENO"
[ "${out}" = 11 ] || ng "$LINENO"

out=$(printf 'Hello 123\n' | ./text_find kinds)
[ "$?" = 0 ] || ng "$LINENO"
[ "${out}" = "$(printf 'ひらがな\t0\nカタカナ\t0\n漢字\t0\nハングル\t0\nラテン大文字\t1\nラテン小文字\t4\nキリル大文字\t0\nキリル小文字\t0\n数字\t3\nその他\t0')" ] || ng "$LINENO"

# 日本語
out=$(printf 'あいうアイウ日本語\n' | ./text_find kinds | grep -e '^ひらがな' -e '^カタカナ' -e '^漢字')
[ "${out}" = "$(printf 'ひらがな\t3\nカタカナ\t3\n漢字\t3')" ] || ng "$LINENO"

# 中国語
out=$(printf '你好世界\n' | ./text_find kinds | grep '^漢字')
[ "${out}" = "$(printf '漢字\t4')" ] || ng "$LINENO"

# 韓国語
out=$(printf '한국어\n' | ./text_find kinds | grep '^ハングル')
[ "${out}" = "$(printf 'ハングル\t3')" ] || ng "$LINENO"

# ドイツ語
out=$(printf 'Straße\n' | ./text_find kinds | grep '^ラテン')
[ "${out}" = "$(printf 'ラテン大文字\t1\nラテン小文字\t5')" ] || ng "$LINENO"

# フランス語
out=$(printf 'Été\n' | ./text_find kinds | grep '^ラテン')
[ "${out}" = "$(printf 'ラテン大文字\t1\nラテン小文字\t2')" ] || ng "$LINENO"

# ラテン語
out=$(printf 'Veni vidi vici\n' | ./text_find kinds | grep '^ラテン')
[ "${out}" = "$(printf 'ラテン大文字\t1\nラテン小文字\t11')" ] || ng "$LINENO"

# ロシア語
out=$(printf 'Привет\n' | ./text_find kinds | grep '^キリル')
[ "${out}" = "$(printf 'キリル大文字\t1\nキリル小文字\t5')" ] || ng "$LINENO"

# 記号はその他
out=$(printf 'あ!\n' | ./text_find kinds | grep -e '^ひらがな' -e '^その他')
[ "${out}" = "$(printf 'ひらがな\t1\nその他\t1')" ] || ng "$LINENO"

out=$(printf '' | ./text_find lines)
[ "$?" = 0 ]     || ng "$LINENO"
[ "${out}" = 0 ] || ng "$LINENO"

### STRANGE INPUT ###
out=$(echo x | ./text_find 2> /dev/null)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(echo x | ./text_find unknown 2> /dev/null)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

[ "${res}" = 0 ] && echo OK
exit $res
