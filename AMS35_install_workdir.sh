
#Set the paths to the xschem pdk directory and hspice models
 
export AMS35_PDK_DIR=/secondary/opt/pdk/ams/AMS35_xschem
export AMS35_PDK_MODELS=/secondary/opt/pdk/ams/ngspice
export PROJ_DIR=$(pwd)

export VERILOGA_PATH=/secondary/opt/pdk/veriloga

cp $AMS35_PDK_DIR/.spiceinit .
cp $AMS35_PDK_DIR/xschemrc .
cp $AMS35_PDK_DIR/README_NEW_LIBRARY .
cp $AMS35_PDK_DIR/init_AMS.sh .

ln -s $AMS35_PDK_MODELS

echo "Adding AMS35 symbols library to xschem"
printf "append XSCHEM_LIBRARY_PATH :$AMS35_PDK_DIR\n" >> xschemrc
printf "append XSCHEM_LIBRARY_PATH :$PROJ_DIR\n" >> xschemrc

echo "Adding Verilog-A symbols library to xschem"
printf "append XSCHEM_LIBRARY_PATH :$VERILOGA_PATH\n" >> xschemrc


echo "Adding AMS35 C35 models to .spiceinit in the current directory"
echo "Make sure the env variable SPICE_USERINIT_DIR is set to the current directory"
printf "set sourcepath = ( . /usr/local/lib/ngspice $AMS35_PDK_MODELS $VERILOGA_PATH ) \n" >> .spiceinit

echo "Creating OSDI directory containing compiled Verilog-A models"
echo "Make sure the SPICE_USERINIT_DIR is set to the OSDI directory"
mkdir OSDI
cd OSDI
ln -s $VERILOGA_PATH/*.osdi .
cd ..

echo "Read README_NEW_LIBRARY to create new libraries"
echo "run source init_AMS.sh to set environment variables before calling xschem/ngspice "



