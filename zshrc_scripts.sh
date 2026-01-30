#!/bin/bash

# functions xinu and data are great if you go to purdue
function xinu() {
  local num="${1:-10}"
  if [[ "$(hostname)" == *"purdue.edu"* ]]; then
    #### Update username ####
    ssh username@xinu${num}.cs.purdue.edu
  else
    #### Update username (both times) ####
    ssh -t username@data.cs.purdue.edu "ssh username@xinu${num}.cs.purdue.edu"
  fi
}

function data() {
  #### update username ####
  ssh username@data.cs.purdue.edu
}

alias makec="clear;make"

alias .="pwd"
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias nv="nvim"

