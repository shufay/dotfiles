alias reset_usb="sudo usbmuxd -u -U usbmux"
#alias tmux="TERM=screen-256color-bce tmux attach -t base || tmux new -s base"
alias tmux="TERM=screen-256color tmux"
alias pbcopy='xsel -ib'
alias pbpaste='xsel -ob'
alias rm='rm -I'

# Jupyter lab
alias jl="jupyter-lab"

# CERN
alias lxplus="ssh -Y ufay@lxplus.cern.ch"
alias sftp@lxplus="sftp ufay@lxplus.cern.ch"

# CMT cluster
alias cmt="ssh shufay@cmtrack2.caltech.edu"
alias sftp@cmt="sftp shufay@cmtrack2.caltech.edu"

# pyenv-virtualenvwrapper
alias pv="pyenv virtualenvwrapper"
alias pvl="pyenv virtualenvwrapper_lazy"

# Pauling
alias pauling="ssh suung@pauling.caltech.edu"

# Reichman Rocks
alias rocks="ssh rocks"

# Reichman office desktop
alias office="ssh office_pc"

# Ginsburg
alias gb="ssh su2254@ginsburg.rcs.columbia.edu"
alias ruth="ssh su2254@ruth.rcs.columbia.edu"
alias bader="ssh su2254@bader.rcs.columbia.edu"
alias sftp@gb="sftp su2254@ginsburg.rcs.columbia.edu"
alias @gb="su2254@motion.rcs.columbia.edu"

# ACCESS
# Bridges-2
alias br2="ssh shufay@bridges2.psc.edu"

# Expanse
alias exp="ssh -l shufay expanse.sdsc.xsede.org"

# Delta
alias delta="ssh shufay@login.delta.ncsa.illinois.edu"
alias delta1="ssh shufay@dt-login01.delta.ncsa.illinois.edu"
alias delta2="ssh shufay@dt-login02.delta.ncsa.illinois.edu"
alias delta3="ssh shufay@dt-login03.delta.ncsa.illinois.edu"
alias delta4="ssh shufay@dt-login04.delta.ncsa.illinois.edu"

# FASRC
alias fasrc="ssh shufay@login.rc.fas.harvard.edu"
alias holy5="ssh shufay@holylogin05.rc.fas.harvard.edu"
alias holy6="ssh shufay@holylogin06.rc.fas.harvard.edu"
alias bos5="ssh shufay@boslogin05.rc.fas.harvard.edu"

# Mac mini
alias mini="ssh shufay@dhcp-10-250-248-18.harvard.edu"

# Keyboard
alias ll='ls -alFhG'
alias la='ls -AG'
alias l='ls -CG'
