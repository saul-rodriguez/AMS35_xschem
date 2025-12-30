export FILE_NAME="FAST_NMOS"

declare -a CORNERS=( "tm" "wp" "ws" "wo" "wz" )

# Iterate through the array
for COR in "${CORNERS[@]}"; do
  
  echo "Creating spice file for corner: $COR"

  sed "s/cmos49.lib tm/cmos49.lib $COR/;s/$FILE_NAME.raw/$FILE_NAME_$COR.raw/" ${FILE_NAME}.spice > ${FILE_NAME}_$COR.spice

  ngspice -b ${FILE_NAME}_$COR.spice
  
done


#sed 's/cmos49.lib tm/cmos49.lib wp/;s/FAST_NMOS.raw/FAST_NMOS_wp.raw/' FAST_NMOS.spice > FAST_NMOS_wp.spice


