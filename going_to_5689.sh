#!/bin/bash 
#cd ../Daily-Regimen
swipl --stack_limit=$(sh "$(dirname "$0")/stack_limit.sh" 40) --goal=main --stand_alone=true -o going_to_5689 -c going_to_5689.pl
./going_to_5689