#!/bin/bash
echo "Enter radius:"
read r

area=$(echo "3.14 * $r * $r" | bc)
circumference=$(echo "2 * 3.14 * $r" | bc)

echo "Area = $area"
echo "Circumference = $circumference"
