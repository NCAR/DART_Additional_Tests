# Does the DA of LAND (L63) state being updated by LAND obs

# Command line argument $1 is the ensemble size
@ ens_size = $1

# Namelist has output_sequential_prior_post true and use_sequential_prior_post false
cp filter_files/LAND_LAND_DA_input.nml LAND_LAND/input.nml
cp filter_files/filter_input_list.txt filter_files/filter_output_list.txt LAND_LAND/

# Need the bhrhf table
cp filter_files/bnrhf_qceff_table.csv LAND_LAND/

# Get observations 
cp LAND_ADV/obs_seq.out LAND_LAND/

# Get the state ensembles from the LAND_ATM (ens_out_ there is prior for DA here)

@ ens_index = 1
while($ens_index <= $ens_size)
   cp LAND_ATM/ens_out_$ens_index.nc LAND_LAND/ens_in_$ens_index.nc
   @ ens_index ++
end

# Get the inflation files from PREVIOUS_CYCLE
cp PREVIOUS_CYCLE/LAND_LAND/output_priorinf_mean.nc LAND_LAND/input_priorinf_mean.nc
cp PREVIOUS_CYCLE/LAND_LAND/output_priorinf_sd.nc LAND_LAND/input_priorinf_sd.nc
cp PREVIOUS_CYCLE/LAND_LAND/output_postinf_mean.nc LAND_LAND/input_postinf_mean.nc
cp PREVIOUS_CYCLE/LAND_LAND/output_postinf_sd.nc LAND_LAND/input_postinf_sd.nc

# Do the assimilation; relative DART path from file ../DART_path.ascii

set dartpath = `cat DART_path.ascii`

cd LAND_LAND
../$dartpath/lorenz_63/work/filter

cd ..
