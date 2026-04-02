#!/bin/bash
echo "Enter Cost Price:"
read cp

echo "Enter Selling Price:"
read sp

if [ $sp -gt $cp ]
then
    profit=$((sp-cp))
    echo "Profit = $profit"
elif [ $cp -gt $sp ]
then
    loss=$((cp-sp))
    echo "Loss = $loss"
else
    echo "No Profit No Loss"
fi
