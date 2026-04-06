# Does preparatory setup for cycling LAND (L63) and ATM (L96) strongly-coupled
# cycling demo.

# Create directory for previous (preliminary) cycle
mkdir PREVIOUS_CYCLE

# Create the six subdirectories 
cd PREVIOUS_CYCLE
mkdir ATM_ADV
mkdir LAND_ADV
mkdir ATM_ATM
mkdir LAND_LAND
mkdir ATM_LAND
mkdir LAND_ATM

# Create the files for prior and posterior inflation in each of the DA directories
# The files in the init_conditions directory have inflation starting from a default
# value. The priorinf files in init_conditions can be used for both the
# priorinf and postinf values in the initial DA directories that are being
# filled here. 
cp ../init_conditions/ATM_L96/output_priorinf_mean.nc ATM_ATM/output_priorinf_mean.nc
cp ../init_conditions/ATM_L96/output_priorinf_mean.nc ATM_ATM/output_postinf_mean.nc
cp ../init_conditions/ATM_L96/output_priorinf_sd.nc   ATM_ATM/output_priorinf_sd.nc
cp ../init_conditions/ATM_L96/output_priorinf_sd.nc   ATM_ATM/output_postinf_sd.nc

cp ../init_conditions/LAND_L63/output_priorinf_mean.nc LAND_LAND/output_priorinf_mean.nc
cp ../init_conditions/LAND_L63/output_priorinf_mean.nc LAND_LAND/output_postinf_mean.nc
cp ../init_conditions/LAND_L63/output_priorinf_sd.nc   LAND_LAND/output_priorinf_sd.nc
cp ../init_conditions/LAND_L63/output_priorinf_sd.nc   LAND_LAND/output_postinf_sd.nc

cp ../init_conditions/ATM_L96/output_priorinf_mean.nc ATM_LAND/output_priorinf_mean.nc
cp ../init_conditions/ATM_L96/output_priorinf_mean.nc ATM_LAND/output_postinf_mean.nc
cp ../init_conditions/ATM_L96/output_priorinf_sd.nc   ATM_LAND/output_priorinf_sd.nc
cp ../init_conditions/ATM_L96/output_priorinf_sd.nc   ATM_LAND/output_postinf_sd.nc

cp ../init_conditions/LAND_L63/output_priorinf_mean.nc LAND_ATM/output_priorinf_mean.nc
cp ../init_conditions/LAND_L63/output_priorinf_mean.nc LAND_ATM/output_postinf_mean.nc
cp ../init_conditions/LAND_L63/output_priorinf_sd.nc   LAND_ATM/output_priorinf_sd.nc
cp ../init_conditions/LAND_L63/output_priorinf_sd.nc   LAND_ATM/output_postinf_sd.nc

# Get the state initial ensembles into the appropriate directories
cp ../init_conditions/ATM_L96/ens_out*.nc ATM_LAND/
cp ../init_conditions/LAND_L63/ens_out*.nc LAND_LAND/

# Pop up a directory to where we started and end
cd ..
