# sumtime

![test](https://github.com/komatuzaki/sumtime/actions/workflows/test.yml/badge.svg)

標準入力から読み込んだ時間（`HH:MM` または `HH:MM:SS`）の合計を出力するコマンドです。

## インストール手順

```bash
$ git clone https://github.com/komatuzaki/sumtime.git
$ cd sumtime
$ chmod +x sumtime
```

## 使い方

```bash
$ printf "1:30\n0:45\n2:15\n" | ./sumtime
4:30
```

秒を含めた形式（`HH:MM:SS`）にも対応しています。

```bash
$ printf "0:01:30\n0:02:45\n" | ./sumtime
0:04:15
```

## テスト環境

- Ubuntu 22.04
- Python 3.10

## ライセンス

- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- © 2026 komatuzaki
