#!/bin/bash
#################################################
#						#
#  Simple Intrusion Detection System    	#
#						#
#  https://github.com/dos4s/SimpleIDS.git	#
#						#
#################################################


## Telegram bot token
tgtoken=""
## Telegram alerts destination chat
tgdst=""
## File to embed the alert payload
triggerFile="/etc/bash.bashrc"

## If vars are not set, ask for values
[[ -z triggerFile ]] && read -p "Input the trigger file: " triggerFile
[[ -z $tgtoken ]] && read -p "Input telegram bot token: " tgtoken
[[ -z $tgdst ]] && read -p "Input telegram alerts destination: " tgdst


## TG api call slight obfuscation
sIDS=$( echo 'token="'"$tgtoken"'";dst="'"$tgdst"'";
txt=$(echo  -e "\t⚠️ SHELL ALERT ⚠️\nHost:  $(hostname) \nUser:  $(whoami) \nSessions:\n$(who)")   
curl -q -X POST "https://api.telegram.org/bot$token/sendMessage" \
-d "chat_id=$dst" \
-d "text=${txt} " >/dev/null 2>&1' | base64 | tr -d '\n' )

## Embed payload into triggerfile
echo "echo $sIDS |base64 -d |bash" | tee -a $triggerFile && echo "Payload succesfully appended into $triggerFile!"  



 

