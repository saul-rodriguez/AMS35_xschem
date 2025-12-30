#setting the search path for .spiceinit in the current directory
#the .spiceinit file is configured with the right paths for AMS models

export PROJ_DIR=$(pwd)
export SPICE_USERINIT_DIR=$PROJ_DIR

export NGSPICE_OSDI_DIR=$PROJ_DIR/OSDI

xschem --detach &
 

