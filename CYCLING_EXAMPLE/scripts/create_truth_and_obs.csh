# Script to generate cycle directories, truth integration, and obs
# for coupled demo with L63 and L96

# Get the path to DART models
set dartpath = `cat DART_path.ascii`

# Command line argument $1 is the number of cycles

# Don't do more than 23 cycles to avoid time errors
@ num_cycles = $1

# Get required input files
cp filter_files/bnrhf_qceff_table.csv .

#------------------ LAND MODEL (L63) OBS ------------------------------------
# Create  obs_seq.out files for each cycle of LAND (L63)

# Get the initial perfect model input
cp perfect_model_files/base_land_perfect_input.nc perfect_input.nc
cp perfect_model_files/land_set_def.out set_def.out
cp perfect_model_files/land_input.nml input.nml

@ cycle_index = 1
while($cycle_index <= $num_cycles)
   # Obs every 3600 seconds
   @ seconds = $cycle_index * 3600 - 3600

   # Remove any previous cycle directories
   rm -rf cycle_$cycle_index

   mkdir cycle_$cycle_index
   cd cycle_$cycle_index
   
   # Create subdirectories for the obs
   mkdir LAND_OBS

   # Return to the main directory
   cd ..

   # Create the obs_sequence files for this cycle
$dartpath/lorenz_63/work/create_fixed_network_seq << HERE

1
1
0 $seconds
0 3600

HERE

$dartpath/lorenz_63/work/perfect_model_obs

   # Move the obs_seq files to the cycle directory
   mv obs_seq.in obs_seq.out true_state.nc cycle_$cycle_index/LAND_OBS

   mv perfect_output.nc perfect_input.nc
   
   @ cycle_index ++

end

#------------------ ATM MODEL (L96) OBS ------------------------------------

# Get the initial perfect model input
cp perfect_model_files/base_atm_perfect_input.nc perfect_input.nc
cp perfect_model_files/atm_set_def.out set_def.out
cp perfect_model_files/atm_input.nml input.nml

@ cycle_index = 1
while($cycle_index <= $num_cycles)
   # Obs every 3600 seconds
   @ seconds = $cycle_index * 3600 - 3600

   cd cycle_$cycle_index
   
   # Create subdirectories for the obs
   mkdir ATM_OBS

   # Return to the main directory
   cd ..

   # Create the obs_sequence files for this cycle
$dartpath/lorenz_96/work/create_fixed_network_seq << HERE

1
1
0 $seconds
0 3600

HERE

$dartpath/lorenz_96/work/perfect_model_obs

   # Move the obs_seq files to the cycle directory
   mv obs_seq.in obs_seq.out true_state.nc cycle_$cycle_index/ATM_OBS

   mv perfect_output.nc perfect_input.nc
   
   @ cycle_index ++

end

# Clean up files
rm perfect_input.nc true_state.nc input.nml set_def.out bnrhf_qceff_table.csv

