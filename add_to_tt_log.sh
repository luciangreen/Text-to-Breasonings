#!/bin/bash 
#cd ../Daily-Regimen
swipl --stack_limit=$(sh "$(dirname "$0")/stack_limit.sh" 40) --goal=main --stand_alone=true -o add_to_tt_log -c add_to_tt_log.pl
./add_to_tt_log