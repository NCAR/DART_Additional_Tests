# Demo script to do cycling DA with ATM (L96) and LAND (L63) models 
# Demonstrates file motion and job sequence as template for other implementations

# Specify ensemble size; 20 is maximum number of files available
@ ens_size = 20

# Specify number of cycles; no more than 23
@ num_cycles = 7

# Do initial creation of observation sequence files for each cycle
csh scripts/create_truth_and_obs.csh $num_cycles

# Setup initial files. This populates a hypothetical PREVIOUS_CYCLE that contains
# initial state and inflation files for both models and all pairs of DA
csh scripts/prepare_files.csh

# Cycle through num_cycles
@ cycle_index = 1
while($cycle_index <= $num_cycles)

   # Advance the forecast models (this would be a coupled model in a real application)
   csh scripts/do_forecasts.csh $ens_size $cycle_index

   # Update atmosphere state with atmosphere obs
   csh scripts/do_atm_atm_da.csh $ens_size

   # Update land state with atmosphere obs
   csh scripts/do_land_atm_da.csh $ens_size

   # Update land state with land obs
   csh scripts/do_land_land_da.csh $ens_size

   # Update atmosphere state with land obs
   csh scripts/do_atm_land_da.csh $ens_size

   # Archive files from this cycle and also put them into the PREVIOUS_CYCLE directory
   csh scripts/finish_cycle.csh $cycle_index

   @ cycle_index ++
end


