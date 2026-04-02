#!/bin/bash
echo "Enter a number:"
read n

i=2
flag=0

while [ $i -le $((n/2)) ]
do
    if [ $((n%i)) -eq 0 ]
    then
        flag=1
        break
    fi
    i=$((i+1))
done

if [ $flag -eq 0 ]
then
    echo "$n is Prime"
else
    echo "$n is Not Prime"
fi
