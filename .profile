# ~/.profile: executed by the command interpreter for login shells.
# This file is not read by bash(1), if ~/.bash_profile or ~/.bash_login
# exists.
# see /usr/share/doc/bash/examples/startup-files for examples.
# the files are located in the bash-doc package.
# the default umask is set in /etc/profile; for setting the umask
# for ssh logins, install and configure the libpam-umask package.
#umask 022
# if running bash
if [ -n "$BASH_VERSION" ]; then
    # include .bashrc if it exists
    if [ -f "$HOME/.bashrc" ]; then
	. "$HOME/.bashrc";
    fi
fi

# scp for Delta
scp_to_delta() {
    scp "$1" shufay@login.delta.ncsa.illinois.edu:"$2"
}

scp_dir_to_delta() {
    scp -r "$1" shufay@login.delta.ncsa.illinois.edu:"$2"
}

scp_from_delta() {
  scp shufay@login.delta.ncsa.illinois.edu:"$1" "$2"
}

scp_dir_from_delta() {
  scp -r shufay@login.delta.ncsa.illinois.edu:"$1" "$2"
}

# scp for Bridges-2
scp_from_br2() {
  scp shufay@data.bridges2.psc.edu:"$1" "$2"
}

scp_dir_from_br2() {
  scp -r shufay@data.bridges2.psc.edu:"$1" "$2"
}

scp_to_br2() {
    scp "$1" shufay@data.bridges2.psc.edu:"$2"
}

scp_dir_to_br2() {
    scp -r "$1" shufay@data.bridges2.psc.edu:"$2"
}

# scp for Ginsburg
scp_from_gb() {
  scp su2254@motion.rcs.columbia.edu:"$1" "$2"
}

scp_dir_from_gb() {
  scp -r su2254@motion.rcs.columbia.edu:"$1" "$2"
}

scp_to_gb() {
    scp "$1" su2254@motion.rcs.columbia.edu:"$2"
}

scp_dir_to_gb() {
    scp -r "$1" su2254@motion.rcs.columbia.edu:"$2"
}

# scp for FASRC
scp_from_rc() {
  scp shufay@login.rc.fas.harvard.edu:"$1" "$2"
}

scp_dir_from_rc() {
  scp -r shufay@login.rc.fas.harvard.edu:"$1" "$2"
}

scp_to_rc() {
    scp "$1" shufay@login.rc.fas.harvard.edu:"$2"
}

scp_dir_to_rc() {
    scp -r "$1" shufay@login.rc.fas.harvard.edu:"$2"
}

# scp for office PC
scp_from_office() {
  scp -P 22142 shufay@128.59.114.230:"$1" "$2"
}

scp_dir_from_office() {
  scp -r -P 22142 shufay@128.59.114.230:"$1" "$2"
}

scp_to_office() {
    scp -P 22142 "$1" shufay@128.59.114.230:"$2"
}

scp_dir_to_office() {
    scp -r -P 22142 "$1" shufay@128.59.114.230:"$2"
}


# Terminal
export PS1="\[\e[0m\]\w \[\e[36m\]\$ \[\e[0m\]"
export TERM="xterm-256color"
export CLICOLOR=1 # For `ls` colorized output.
export LSCOLORS=gxfxcxdxbxegedabagacad

# pyscf
export PYTHONPATH=""
export PYTHONPATH=~/Documents/pyscf
#export LD_LIBRARY_PATH=/Users/shufay/Documents/pyscf/pyscf/lib/.:$LD_LIBRARY_PATH
#export LD_LIBRARY_PATH=/Users/shufay/Documents/pyscf/pyscf/lib/./deps/lib:$LD_LIBRARY_PATH

# qchem
export SVNROOT=https://jubilee.q-chem.com/svnroot
export QCSVN=$SVNROOT/qchem # Q-Chem source code repository
export QCREFSVN=$SVNROOT/qchem_dailyref # Q-Chem reference output repository
export QCAUXSVN=$SVNROOT/qcaux # Q-Chem auxiliary files repository
export QCMANUAL=$SVNROOT/qchem_manual # Q-Chem Manual repository
export SVN_EDITOR nvim # optional, change the default editor for SVN;
                       # also see VISUAL and/or EDITOR (https://unix.stackexchange.com/q/4859)
export LD_LIBRARY_PATH="/Users/shufay/Documents/fftw-3.3.10/build/lib:$LD_LIBRARY_PATH"

# pyenv
export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"

if command -v pyenv 1>/dev/null 2>&1; then
    eval "$(pyenv init -)"
fi

export WORKON_HOME=~/envs
#eval "$(pyenv init -)"

# pypinfo
export PATH="$PYPINFO_BIN:$PATH"

# Ruby
source $(brew --prefix)/opt/chruby/share/chruby/chruby.sh
source $(brew --prefix)/opt/chruby/share/chruby/auto.sh
chruby ruby-3.1.3


# >>> juliaup initialize >>>

# !! Contents within this block are managed by juliaup !!

case ":$PATH:" in
    *:/Users/shufay/.juliaup/bin:*)
        ;;

    *)
        export PATH=/Users/shufay/.juliaup/bin${PATH:+:${PATH}}
        ;;
esac

# <<< juliaup initialize <<<
export PATH="$HOME/.local/bin:$PATH"
