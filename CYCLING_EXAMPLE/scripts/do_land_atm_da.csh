# Does DA for LAND (L63) state being updated by ATM (L96) obs

# Command line argument $1 is the ensemble size
@ ens_size = $1

# Namelist has output_sequential_prior_post fals and use_sequential_prior_post true
cp filter_files/LAND_ATM_DA_input.nml LAND_ATM/input.nml
cp filter_files/filter_output_list.txt filter_files/filter_input_list.txt LAND_ATM/

# Need the bhrhf table
cp filter_files/bnrhf_qceff_table.csv LAND_ATM/

# Get observations 
cp ATM_ATM/obs_seq.final LAND_ATM/obs_seq.out

# Get the state ensembles from the LAND_ADV (ens_out_ there is prior for DA here)

@ ens_index = 1
while($ens_index <= $ens_size)
   cp LAND_ADV/ens_out_$ens_index.nc LAND_ATM/ens_in_$ens_index.nc
   @ ens_index ++
end

# Get the inflation files from PREVIOUS_CYCLE
cp PREVIOUS_CYCLE/LAND_ATM/output_priorinf_mean.nc LAND_ATM/input_priorinf_mean.nc
cp PREVIOUS_CYCLE/LAND_ATM/output_priorinf_sd.nc LAND_ATM/input_priorinf_sd.nc
cp PREVIOUS_CYCLE/LAND_ATM/output_postinf_mean.nc LAND_ATM/input_postinf_mean.nc
cp PREVIOUS_CYCLE/LAND_ATM/output_postinf_sd.nc LAND_ATM/input_postinf_sd.nc

# Do the assimilation; relative DART path from file ../DART_path.ascii

set dartpath = `cat DART_path.ascii`

cd LAND_ATM
../$dartpath/lorenz_63/work/filter

cd ..
