#!/bin/sh

tmp=/tmp/$$

ERROR_EXIT() {
    echo "$1"
    rm -f $tmp-*
    exit 1
}

# テスト1: 12 18 → 6
echo "6" > $tmp-exp
./gcd.sh 12 18 > $tmp-ans
diff $tmp-exp $tmp-ans || ERROR_EXIT "test1 failed"

# テスト2: 24 36 → 12
echo "12" > $tmp-exp
./gcd.sh 24 36 > $tmp-ans
diff $tmp-exp $tmp-ans || ERROR_EXIT "test2 failed"

# テスト3: 7 13 → 1
echo "1" > $tmp-exp
./gcd.sh 7 13 > $tmp-ans
diff $tmp-exp $tmp-ans || ERROR_EXIT "test3 failed"

# テスト4: 引数不足
./gcd.sh > /dev/null 2>&1
[ $? -eq 1 ] || ERROR_EXIT "test4 failed"

# テスト5: 文字列入力
./gcd.sh aaa 18 > /dev/null 2>&1
[ $? -eq 1 ] || ERROR_EXIT "test5 failed"

# テスト6: 小数入力
./gcd.sh 12.5 18 > /dev/null 2>&1
[ $? -eq 1 ] || ERROR_EXIT "test6 failed"

# テスト7: 負数入力
./gcd.sh -3 18 > /dev/null 2>&1
[ $? -eq 1 ] || ERROR_EXIT "test7 failed"

rm -f $tmp-*

echo "OK"
