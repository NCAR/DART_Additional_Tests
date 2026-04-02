# Updates directories and archives results from the current cycle

# Command line argument $1 is the cycle number
@ cycle_num = $1

# Move current cycles 6 working directories into the PREVIOUS_CYCLE directory
rm -f PREVIOUS_CYCLE
mkdir PREVIOUS_CYCLE

cp -rf ATM_ADV/ LAND_ADV/ ATM_ATM/ ATM_LAND/ LAND_LAND/ LAND_ATM/  PREVIOUS_CYCLE/
mv -f  ATM_ADV/ LAND_ADV/ ATM_ATM/ ATM_LAND/ LAND_LAND/ LAND_ATM/  cycle_$cycle_num

