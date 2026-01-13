#!/bin/bash

bar=" ▂▃▄▅▆▇█"
config_file="/tmp/polybar_cava_config"

echo "
[general]
bars = 18
[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 7
" > $config_file

cava -p $config_file | while read -r line; do
    # Replace numbers with bars using Bash's internal string replacement
    # This avoids calling 'sed' entirely
    output="${line//0/${bar:0:1}}"
    output="${output//1/${bar:1:1}}"
    output="${output//2/${bar:2:1}}"
    output="${output//3/${bar:3:1}}"
    output="${output//4/${bar:4:1}}"
    output="${output//5/${bar:5:1}}"
    output="${output//6/${bar:6:1}}"
    output="${output//7/${bar:7:1}}"
    output="${output//;/}"
    
    echo "$output"
done
