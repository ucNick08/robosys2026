# text_find

## text_findとは
![test](https://github.com/ucNick08/robosys2026/actions/workflows/test.yml/badge.svg)

- text_findは、引き渡した文章もしくはテキストファイルの統計を調べることができるプログラムです。
- 何の統計を調べたいかはユーザー側が指定できます。

## インストール
```
$ git clone https://github.com/ucNick08/robosys2026.git
$ cd robosys2026
$ chmod +x text_find
```
- サンプルテキストを入れたい場合はtext_findと同じリポジトリ内に配置すること。
## 使い方
- 標準入力に調べたいテキストを渡し、引数で調べる内容を指定します。

 
- 行数統計：lines
```
$ printf 'Hello 123\n' | ./text_find lines
1
```
  - 全体の文字数統計（空白と改行は数えません）：chars
```
$ printf 'Hello 123\n' | ./text_find chars
8
```
  - 文字のおおまかな種類統計（空白と改行は数えません）：kinds
```
$ printf 'こんにちは Hello Привет 한국어 你好\n' | ./text_find kinds
ひらがな        5
カタカナ        0
漢字    2
ハングル        3
ラテン大文字    1
ラテン小文字    4
キリル大文字    1
キリル小文字    5
数字    0
その他  0
```
     - kindsの分類の説明

| 分類 | 対象 |
|---|---|
| ひらがな、カタカナ | 日本語のかな |
| 漢字 | 日本語と中国語の漢字（区別しません） |
| ハングル | 韓国語の文字 |
| ラテン大文字、ラテン小文字 | 英語、ドイツ語、フランス語、ラテン語など。ä、é、ß のような記号つきの文字も含みます |
| キリル大文字、キリル小文字 | ロシア語などの文字 |
| 数字 | 10進数の数字 |
| その他 | 上のどれにも当てはまらないもの（記号、句読点など） |

- ファイルを渡す場合
```
$ ./text_find kinds < sample.text
ひらがな        0
カタカナ        0
漢字    0
ハングル        0
ラテン大文字    97
ラテン小文字    4547
キリル大文字    0
キリル小文字    0
数字    0
その他  155
```

## 動作環境
- OS: Ubuntu 24.04 LTS
- Python: 3.10〜3.14（テスト済み）

## テスト
```
$ chmod +x test.bash
$ ./test.bash
OK
```

## 著作権とLICENSE
- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- "sample.text"の内容はL. Frank Baum『The Wonderful Wizard of Oz』の第1章の原文です。
- 出典: https://tadokubase.com/read/the-wonderful-wizard-of-oz
   - この作品は著作権の保護期間が終了しています。
- © 2026 Chikato Onodera


