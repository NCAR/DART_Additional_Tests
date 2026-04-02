# Does the DA of ATM (L96) state being updated by ATM obs

# Namelist has output_sequential_prior_post true and use_sequential_prior_post false
# Modify default L96 DA input.nml to have this, or just have one stashed
cp ATM_ATM_DA_input.nml ATM_ATM/input.nml
cp filter_input_list.txt filter_output_list.txt ATM_ATM/

# Need the bhrhf table
cp bnrhf_qceff_table.csv ATM_ATM/

# Get observations 
cp ATM_ADV/obs_seq.out ATM_ATM/

# Get the state ensembles from the ATM_ADV (ens_out_ there is prior for DA here)
# Could make this an argument, but for demo just stick with 20 everywhere
@ ens_size = 20

@ ens_index = 1
while($ens_index <= $ens_size)
   cp ATM_ADV/ens_out_$ens_index.nc ATM_ATM/ens_in_$ens_index.nc
   @ ens_index ++
end

# Get the inflation files from PREVIOUS_CYCLE
cp PREVIOUS_CYCLE/ATM_ATM/output_priorinf_mean.nc ATM_ATM/input_priorinf_mean.nc
cp PREVIOUS_CYCLE/ATM_ATM/output_priorinf_sd.nc ATM_ATM/input_priorinf_sd.nc
cp PREVIOUS_CYCLE/ATM_ATM/output_postinf_mean.nc ATM_ATM/input_postinf_mean.nc
cp PREVIOUS_CYCLE/ATM_ATM/output_postinf_sd.nc ATM_ATM/input_postinf_sd.nc

# Do the assimilation; relative DART path from file ../DART_path.ascii

set dartpath = `cat DART_path.ascii`

cd ATM_ATM
$dartpath/lorenz_96/work/filter

cd ..
