# Does the DA updating ATM (L96) state with LAND (L63) observations

# Command line argument $1 is the ensemble size
@ ens_size = $1

# Namelist has output_sequential_prior_post true and use_sequential_prior_post false
cp filter_files/ATM_LAND_DA_input.nml ATM_LAND/input.nml
cp filter_files/filter_output_list.txt filter_files/filter_input_list.txt ATM_LAND/

# Need the bhrhf table
cp filter_files/bnrhf_qceff_table.csv ATM_LAND/

# Get observations 
cp LAND_LAND/obs_seq.final ATM_LAND/obs_seq.out

# Get the state ensembles from the ATM_LAND (ens_out_ there is prior for DA here)

@ ens_index = 1
while($ens_index <= $ens_size)
   cp ATM_ATM/ens_out_$ens_index.nc ATM_LAND/ens_in_$ens_index.nc
   @ ens_index ++
end

# Get the inflation files from PREVIOUS_CYCLE
cp PREVIOUS_CYCLE/ATM_LAND/output_priorinf_mean.nc ATM_LAND/input_priorinf_mean.nc
cp PREVIOUS_CYCLE/ATM_LAND/output_priorinf_sd.nc ATM_LAND/input_priorinf_sd.nc
cp PREVIOUS_CYCLE/ATM_LAND/output_postinf_mean.nc ATM_LAND/input_postinf_mean.nc
cp PREVIOUS_CYCLE/ATM_LAND/output_postinf_sd.nc ATM_LAND/input_postinf_sd.nc

# Do the assimilation; relative DART path from file ../DART_path.ascii

set dartpath = `cat DART_path.ascii`

cd ATM_LAND
../$dartpath/lorenz_96/work/filter

cd ..
