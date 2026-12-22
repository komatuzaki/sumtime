# sumtime

標準入力から読み込んだ時間（`HH:MM` または `HH:MM:SS`）の合計を出力するコマンドです。

![test](https://github.com/<komatuzaki>/sumtime/actions/workflows/test.yml/badge.svg)

## 使い方

```bash
printf "1:30\n0:45\n2:15\n" | ./sumtime
