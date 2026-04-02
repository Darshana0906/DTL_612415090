#!/bin/bash

sum=0
count=0

echo "Enter numbers (program stops on non-number input):"

while true
do
    read num

    # check if input is NOT a number
    if ! [[ "$num" =~ ^-?[0-9]+(\.[0-9]+)?$ ]]
    then
        echo "You entered a non-numeric value."
        break
    fi

    sum=$(echo "$sum + $num" | bc)
    count=$((count + 1))
done

if [ $count -eq 0 ]
then
    echo "No valid numbers entered."
else
    avg=$(echo "scale=2; $sum / $count" | bc)
    echo "Sum = $sum"
    echo "Average = $avg"
fi
