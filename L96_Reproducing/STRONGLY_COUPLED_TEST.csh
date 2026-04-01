# Script to text various namelist options for reprocuding with sequential_prior_posterior
# files in L96.

# Set the relative path to find the compiled filter program
set FILTER_PATH = "../../DART/models/lorenz_96/work/"

# Clean up files from old tests to avoid any confusion
rm diff.nc
rm obs_seq.final
rm obs_seq.sequential_prior
rm filter_output.nc
rm orig_filter_output.nc

# Need to set the namelist to do output_sequential 
cp STRONGLY_COUPLED_TEST_input.nml input.nml

vi input.nml << HERE
:1,\$s/DO_OUTPUT_SEQUENTIAL/.true./g
:1,\$s/DO_USE_SEQUENTIAL/.false./g
:1,\$s/OBS_SEQ_EXTENSION/out/g
:wq
HERE

# Run the filter
mpirun -np 7 $FILTER_PATH/filter

# Move the filter restart and obs_seq.final
cp obs_seq.final obs_seq.sequential_prior
mv filter_output.nc orig_filter_output.nc

# Setup for the comparison run
# Need to set the namelist to do use_sequential 
cp STRONGLY_COUPLED_TEST_input.nml input.nml

vi input.nml << HERE
:1,\$s/DO_OUTPUT_SEQUENTIAL/.false./g
:1,\$s/DO_USE_SEQUENTIAL/.true./g
:1,\$s/OBS_SEQ_EXTENSION/sequential_prior/g
:wq
HERE

# Rerun the filter
mpirun -np 5 $FILTER_PATH/filter

# Generate some difference for restart
ncdiff filter_output.nc orig_filter_output.nc diff.nc


