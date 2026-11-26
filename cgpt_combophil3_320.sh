#!/bin/bash 
#cd ../Text-to-Breasonings
swipl --stack-limit=$(sh "$(dirname "$0")/stack_limit.sh" 54) --goal=main --stand_alone=true -o cgpt_combophil3_sh -c cgpt_combophil3_sh.pl
./cgpt_combophil3_sh 320
