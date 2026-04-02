# Do forecasts for current cycle for the coupled system
# For now, just simulating a coupled model by integrating 
# LAND (L63) and ATM (L96) separately. The details of the model
# advance are not central to this scripting demonstration.

# Command line argument $1 is the cycle number
@ cycle_num = $1

# Create all six subdirectories for the current cycle
mkdir ATM_ADV
mkdir LAND_ADV
mkdir ATM_ATM
mkdir LAND_LAND
mkdir ATM_LAND
mkdir LAND_ATM

# Get the final updated state ensembles from the previous cycle

# Could make this an argument, but for demo just stick with 20 everywhere
@ ens_size = 20

@ ens_index = 1
while($ens_index <= $ens_size)
   # ATM state
   cp PREVIOUS_CYCLE/ATM_LAND/ens_out_$ens_index.nc ATM_ADV/ens_in_$ens_index.nc
   # ATM obs
   cp cycle_$cycle_num/ATM_OBS/obs_seq.out ATM_ADV/

   # LAND state
   cp PREVIOUS_CYCLE/LAND_LAND/ens_out_$ens_index.nc LAND_ADV/ens_in_$ens_index.nc
   # LAND obs
   cp cycle_$cycle_num/LAND_OBS/obs_seq.out LAND_ADV/

   @ ens_index ++
end

# Forecast advances must use an input.nml that has no inflation since inflation
# is applied in the DA step. Using filter with no inflation just to advance the 
# model.

# Even simpler for starters, forecasts are just persistence
# Copy previous posterior to current cycle prior
cp PREVIOUS_CYCLE/ATM_LAND/ens_out_*.nc ATM_ADV
cp PREVIOUS_CYCLE/LAND_LAND/ens_out_*.nc LAND_ADV


