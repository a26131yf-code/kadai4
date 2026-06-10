#!/bin/sh

# 1.引数が2個かチェック
if [ $# -ne 2 ]; then
  echo "エラー: 引数は2つ指定してください"
  exit 1
fi

# 2. 引数が自然数かチェック
expr $1 + $2 > /dev/null 2>&1
if [ $? -ge 2 ]; then
    echo "エラー：引数は自然数を入力してください" 1>&2
    exit 1
fi

if [ $1 -le 0 ] || [ $2 -le 0 ]; then
    echo "エラー：引数は自然数を入力してください" 1>&2
    exit 1
fi

# 3. 引数を指定
a=$1
b=$2

# 4.ユーグリットの互除法の実行
while [ $b -ne 0 ]
do
    r=$((a % b))
    a=$b
    b=$r
done

echo $a
