#!/bin/bash 
#cd ../Daily-Regimen
swipl --stack_limit=$(sh "$(dirname "$0")/stack_limit.sh" 40) --goal=main --stand_alone=true -o attention_needed_bell -c attention_needed_bell.pl
./attention_needed_bell