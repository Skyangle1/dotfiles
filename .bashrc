#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

# OpenCLAW - Quinnelle alias
alias q='openclaw agent --session-id "cc520e39-1611-4cf1-b86c-196affcf97d1" --message'
alias quinnelle='openclaw agent --session-id "cc520e39-1611-4cf1-b86c-196affcf97d1" --message'

# Quinnelle function dengan session selector
qq() {
  openclaw agent --session-id "cc520e39-1611-4cf1-b86c-196affcf97d1" --message "$*"
}
