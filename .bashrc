#!/bin/bash

source ~/.env
source ~/.alias

function up(){
  for i in $(seq 1 $1); do
    cd ..
  done
}


function goGitMyAbbreviations(){
    cd /C/gitRepository/git/Consulting.Project.Tools
    vi Abbreviations.md
    git diff Abbreviations.md
}

function goGitMyDev(){
    cd /C/gitRepository/git
}


function goGitMyDotFiles(){
  cd /C/gitRepository/git/dot.files
  git status
}

function goGitThirdPartyClones(){
    cd /C/gitRepository/thirdparty.github.clones
}

function goGitMyPersonalPrivateScripts() {
  cd /C/gitRepository/git/Personal.Private.Scripts
  git status
}



function goListMyFunctions(){
  echo "goListMyFunctions() - output list of my bash function definitions, defined in .bashrc"
	echo "- goGitMyAbbreviations"
	echo "- goGitMyDev"
	echo "- goGitMyDotFiles"
  echo "- goGitMyPersonalPrivateScripts"
	echo "- goGitThirdPartyFunctions"
}


#export these variables so that they will be sent over SSH
export GIT_AUTHOR_NAME="Kelvin D. Meeks"
export GIT_COMMITTER_NAME="Kelvin D. Meeks"

export MAVEN_OPTS=-Xmx512m


goListMyFunctions
goGitMyDev
pwd

