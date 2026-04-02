#!/bin/bash
echo "Enter your marks : "
read marks
if [ $marks -gt 90 ]
then 
	echo "DIVISON I"
elif [ $marks -gt 80 ]
then
	echo "DIVISON II"
elif [ $marks -gt 80 ]
then
	echo "DIVISON III"
elif [ $marks -gt 60 ]
then
	echo "DIVISON IV"
else
	echo "DIVISON V"
fi
