#!/bin/bash 
cd ../Text-to-Breasonings
swipl --stack_limit=$(sh "$(dirname "$0")/stack_limit.sh" 40) --goal=main --stand_alone=true -o group_meditation -c group_meditation.pl 
./group_meditation 