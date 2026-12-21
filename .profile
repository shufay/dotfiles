# .bash_profile

# Get the aliases and functions.
if [ -f ~/.bashrc ]; then
	. ~/.bashrc
fi

# -----------------------------------------------------------------------------
# User specific environment and startup programs.
# -----------------------------------------------------------------------------
# Terminal.
export PS1="\[\e[0m\]\w \[\e[36m\]fasrc \$ \[\e[0m\]"
export TERM="xterm-256color"
export CLICOLOR=1 # For `ls` colorized output.
export LSCOLORS=gxfxcxdxbxegedabagacad

# -----------------------------------------------------------------------------
# SCP commnds.
# -----------------------------------------------------------------------------
# scp for Delta.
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

# scp for Ginsburg.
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

# scp for FASRC.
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

# scp for office PC.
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

# -----------------------------------------------------------------------------
# Load modules.
# -----------------------------------------------------------------------------
module load Anaconda2/2019.10-fasrc01
module load intelpython/3.9.16-fasrc01
module load cmake/3.30.3-fasrc01
#module load cmake/3.31.6-fasrc01
#module load cmake/4.2.3-fasrc01

# Intel.
module load intel/24.0.1-fasrc01
module load intelmpi/2021.11-fasrc01
module load intel-mkl/24.0.1-fasrc01
source /n/sw/intel-oneapi-2024.0.1/setvars.sh
module load hdf5/1.14.4-fasrc01

# GPUs.
module load cuda/12.4.1-fasrc01

# GCC.
# Need this version of gcc for fftw and hdf5.
#module load gcc/14.2.0-fasrc01  
#module load openmpi/5.0.5-fasrc01
#module load gcc/13.2.0-fasrc01  
#module load openmpi/5.0.2-fasrc01
#module load fftw/3.3.10-fasrc01
#module load hdf5/1.14.4-fasrc01
#module load hdf5/1.14.3-fasrc01

# -----------------------------------------------------------------------------
# Export paths.
# -----------------------------------------------------------------------------
# Fresh PATH.
remove_from_path() {
    local dir="$1"
    PATH=":$PATH:"
    PATH="${PATH//:$dir:/:}"
    PATH="${PATH#:}"
    PATH="${PATH%:}"
    export PATH
}

remove_from_path "/n/home10/shufay/qcpbc/bin"

# pyscf.
export PYTHONPATH=""

# qcpbc.
#export QCPBC=/n/home10/shufay/qcpbc
#export QCAUX=$QCPBC/qcaux
#export QCSCRATCH=/n/netscratch/joonholee_lab/Lab/shufay/qchem
#export PATH=$PATH:$QCPBC/bin

# pyqcpbc.
#export PYTHONPATH=/n/home10/shufay/qcpbc/build/libpbc/pyqcpbc:$PYTHONPATH
#export LD_LIBRARY_PATH=/n/sw/helmod-rocky8/apps/Core/gcc/13.2.0-fasrc01/lib:$LD_LIBRARY_PATH

# -----------------------------------------------------------------------------
# Conda.
# -----------------------------------------------------------------------------
conda deactivate
conda deactivate
