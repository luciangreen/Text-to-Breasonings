#!/bin/bash 
#cd ../Daily-Regimen
swipl --stack_limit=$(sh "$(dirname "$0")/stack_limit.sh" 40) --goal=main --stand_alone=true -o get_y -c get_y.pl
./get_y