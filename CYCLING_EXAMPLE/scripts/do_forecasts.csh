# Do forecasts for current cycle for the coupled system
# For now, just simulating a coupled model by integrating 
# LAND (L63) and ATM (L96) separately. The details of the model
# advance are not central to this scripting demonstration.

# Command line argument $1 is the ensemble size
@ ens_size = $1

# Command line argument $2 is the cycle number
@ cycle_num = $2

# Create all six subdirectories for the current cycle
mkdir ATM_ADV
mkdir LAND_ADV
mkdir ATM_ATM
mkdir LAND_LAND
mkdir ATM_LAND
mkdir LAND_ATM

# Get the path from the parent directory to DART models
set dartpath = `cat DART_path.ascii`

# Get the obs sequences into the advance directories
# ATM obs
cp cycle_$cycle_num/ATM_OBS/obs_seq.out ATM_ADV/
# LAND obs
cp cycle_$cycle_num/LAND_OBS/obs_seq.out LAND_ADV/

# Get the final updated state ensembles from the previous cycle

@ ens_index = 1
while($ens_index <= $ens_size)
   # ATM state
   cp PREVIOUS_CYCLE/ATM_LAND/ens_out_$ens_index.nc ATM_ADV/ens_in_$ens_index.nc

   # LAND state
   cp PREVIOUS_CYCLE/LAND_LAND/ens_out_$ens_index.nc LAND_ADV/ens_in_$ens_index.nc

   @ ens_index ++
end

# Because of deficiencies in current filter_mod, the advance of the model state
# is a weird process. Higher order model users should ignore this process which
# is not relevant for models that do their forecasts outside of filter.

#------------------------ ATM Advance
cd ATM_ADV
cp ../filter_files/bnrhf_qceff_table.csv .

# Step 1, do an actual advance that outputs a single file
cp ../filter_files/ATM_ADV_PHASE1_input.nml input.nml
cp ../filter_files/filter_input_list.txt .
cp ../filter_files/single_filter_output_list.txt filter_output_list.txt
../$dartpath/lorenz_96/work/filter

# Copy the single file holding all ensemble member forecasts to an input file
cp filter_output.nc filter_input.nc

# Step 2, do a filter that will not advance, reads in single file, outputs multiple files
cp ../filter_files/ATM_ADV_PHASE2_input.nml input.nml
cp ../filter_files/single_filter_input_list.txt filter_input_list.txt
cp ../filter_files/filter_output_list.txt .
../$dartpath/lorenz_96/work/filter

#------------------------ LAND Advance

cd ../LAND_ADV
cp ../filter_files/bnrhf_qceff_table.csv .

# Step 1, do an actual advance that outputs a single file
cp ../filter_files/LAND_ADV_PHASE1_input.nml input.nml
cp ../filter_files/filter_input_list.txt .
cp ../filter_files/single_filter_output_list.txt filter_output_list.txt
../$dartpath/lorenz_63/work/filter

# Copy the single file holding all ensemble member forecasts to an input file
cp filter_output.nc filter_input.nc

# Step 2, do a filter that will not advance, reads in single file, outputs multiple files
cp ../filter_files/LAND_ADV_PHASE2_input.nml input.nml
cp ../filter_files/single_filter_input_list.txt filter_input_list.txt
cp ../filter_files/filter_output_list.txt .
../$dartpath/lorenz_63/work/filter
