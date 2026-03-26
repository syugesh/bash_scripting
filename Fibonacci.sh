#!/bin/bash

n=10
a=0
b=1
for (( i=2;i<=n;i++ ))
do
	temp=$((a+b))
	a=$b
	b=$temp
done

echo "$b"

