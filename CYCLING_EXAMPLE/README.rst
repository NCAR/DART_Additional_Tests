The directory CYCLING_EXAMPLE includes files and scripting for a simple
example showing how the DART strongly-coupled DA capability can be used for
two models. The example has an idealized atmosphere model that is referred to 
as ATM and is actually the standard 40-variable Lorenz-96 model. It also 
has an idealized land model that is referred to as LAND and is actually the
standard Lorenz-63 3-variable model.

The file DART_path.ascii contains a single text line that is the path from 
the CYCLING_EXAMPLE/ directory to the models directory in a DART directory for
which the lorenz_96/work/ lorenz_63/work/ directories contain compiled versions
of DART programs. 

The coupled DA procedure proceeds as follows and is controlled by the script
cycling_da.csh in the CYCLING_EXAMPLE main directory. Note that all other scripts
are stored in the scripts subdirectory.

A. A sequence of truth and observation sequence files is created.
B. In preparation for cycling, initial files are created from a fictitious
previous time step.
C. The strongly-coupled DA is repeated for a number of cycles:
   1. Synthetic forecasts are made to get the initial priors;
   2. The ATM state is updated using ATM observations;
   3. The LAND state is updated using ATM observations;
   4. The LAND state is updated using LAND observations;
   5. The ATM state is updated using LAND observations;
   6. Results of this cycle are stored to be available as the previous cycle.


A directory named cycle_# is created to hold the data for each cycle where # is the
integer number of the cycle. Note that the current example is limited to a total
of 23 cycles to avoid the need to deal with multiple days in the calendar. 
Script create_truth_and_obs.csh creates the cycle directories and advances a single
copy of the ATM and LAND models to create files true_state.nc for each cycle. It
also creates the obs_seq.out files for both models for each cycle.

Work for the current cycle is conducted in 6 directories. Each stores the needed input 
and output files and the work is done by an associated script
   i. ATM_ADV: ATM model is advanced here by script do_forecasts.csh;
   ii. LAND_ADV: LAND model is advanced here by script do_forecasts.csh;
   iii. ATM_ATM: DA for ATM state updated with ATM obs by script do_atm_atm.csh;
   iv. LAND_ATM: DA for LAND state updated with ATM obs by script do_land_atm_da.csh;
   v. LAND_LAND: DA for LAND state updated with LAND obs by script do_land_land_da.csh;
   vi. ATM_LAND: DA for ATM state updated with LAND obs by script do_atm_land_da.csh.

When the current cycle is completed, script finish_cycle.csh moves the six working
directories into a directory called PREVIOUS_CYCLE and also archives them in the
cycle_# directory for the cycle being completed. 

A detailed description of the function of each of the scripts follows:

1. cycling_da.csh: Sets the ens_size (20 max) and number of cycles (23 max). 
Calls the rest of the scripts as in the high-level outline above.

2. create_truth_and_obs.csh: Required command line arguments is number of
cycles. Gets perfect_input.nc files for ATM and LAND models from
perfect_model_files/ directory along with a namelist and a set_def.out for
creating obs_sequence files. Creates subdirectories LAND_OBS and ATM_OBS
in each cycle_# directory. Advances the models with perfect_model_obs and stores 
the obs_seq.in, obs_seq.out and true_state.nc files in the LAND_OBS and
ATM_OBS subdirectories.

3. prepare_files.csh: Creates a 'fictitious' PREVIOUS_CYCLE directory that 
has all files needed to start the first cycle of DA. Creates the six 
subdirectories listed above. Directories ATM_ATM, LAND_LAND, ATM_LAND and
LAND_ATM each need four inflation restart files: output_priorinf_mean.nc,
output_postinf_mean.nc, output_priorinf_sd.nc and output_postinf_sd.nc. These
are obtained from standard initial inflation files that are available in 
the init_conditions directory.

4. do_forecasts.csh: Advances the LAND and ATM models (see note on why the 
process is so convoluted below). For the ATM, gets ens_in_ files for each 
ensemble member from ens_out_ files in PREVIOUS_CYLCE/ATM_LAND directory. 
For the LAND, gets ens_in_ files from ens_out_ files in 
PREVIOUS_CYCLE/LAND_LAND/ directory. Generates ens_out_ files for each 
ensemble member for both models.

5. do_atm_atm_da.csh: This is a standard DA. The required input.nml
is copied from the filter_files/ directory. The observation sequence
obs_seq.out file comes from the ATM_ADV/ directory. The four inflation
input files (prior and posterior, mean and sd) input_priorinf_ and
input_postinf_ come from the PREVIOUS_CYCLE/ATM_ATM directory. 
The ens_in_ files for each ensemble member come from the ens_out_ files 
in the ATM_ADV directory. The output files generated are the update ensembles 
in ens_out_, the updated inflation files in output_priorinf_ and 
output_postinf_, and the obs_seq.final file which includes the sequential
prior obsevations that are needed for the strongly-coupled LAND DA in the
next script.

6. do_land_atm_da.csh: Does the strongly-coupled DA for the LAND being
impacted by ATM obs. The input.nml is copied from the filter_files/ directory.
The obs_seq.out file which is input to filter is copied from 
ATM_ATM/obs_seq.final. The input_priorinf_ and input_postinf_ files are
copies from PREVIOUS_CYCLE/LAND_ATM/. The ens_in_ files for each
ensemble member come from the ens_out_ files in the LAND_ADV directory.
Output is the updated ens_out_ files and the updated inflation files
output_priorinf_ and output_postinf_.

7. do_land_land_da.csh: This is a standard DA. The required input.nml
is copied from the filter_files/ directory. The observation sequence
obs_seq.out comes from the LAND_ADV/ directory. The four inflatio 
input files input_priorinf_ and input_postinf_ come from the 
PREVIOUS_CYCLE/LAND_LAND/ directory. The ens_in_ files for each ensemble
member come from the ens_out_ files inf LAND_ATM/. The output files
are the updated ensembles ens_out_, the updated inflation files
in output_priorinf_ and output_postinf_, and the obs_seq.final file
which includes the sequential prior observations that are needed for
strongly-coupled ATM DA in the next script.

8. do_atm_land_da.csh: Does the stronly-coupled DA for ATM being 
impacted by LAND obs. The input.nml is copied from the filter_files/
directory. The obs_seq.out file which is input to filter is copied 
LAND_LAND/obs_seq.final. The input_priorinf_ and input_postinf_ files
are copies from PREVIOUS_CYCLE/ATM_LAND/. The ens_in_ files for each
ensemble member come from the ens_out_ files in the ATM_ATM/ directory.
Output is the updated ens_out_ files and the update inflation files
in output_priorinf_ and output_postinf_.

9. finish_cycle.csh: Copies the six directories from the current cycle to
PREVIOUS_CYCLE/ and to directory cycle_#.

Note on model advance: This example is not intended to demonstrate science results,
so the 'coupled' LAND/ATM model is not truly a coupled model. Model advances are
done separately for each component and there is no true coupling. Also, the model
advance procedure performed by the script do_forecasts.csh is quite indirect due
to the current limitations of DART models advances for low-order models. Users
of larger models should not study the details of this model advance procedure.

Three directories under CYCLING_EXAMPLE/ contain files that are required to 
run the scripts. 

A. The perfect_model_files/ directory contains files that are needed
to run perfect_model_obs for both models. This includes a namelist for each
model, a set_def.out describing the static observing system for each model,
and a single initial condition file for each model

B. The filter_files/ directory contains files needed to execute the model
advances. This includes four namelist files for each model. The model 
advances make use of the namelists ATM_ADV_PHASE1_input.nml and 
ATM_ADV_PHASE2_input.nml while the LAND model has a similar pair. The
do_forecasts.csh script explains why two phases are needed to advance
the low-order models in the current version of DART. There is also an
input.nml file for each DA step for each model, in ATM_ATM_DA_input.nml
and ATM_LAND_DA_input.nml for the ATM model and corresponding names
for the LAND model. There is also a bnrhf_qceff_table.csv file that uses the full
BNHRF capability. Finally, files filter_output_list.text and 
filter_input_list.txt define that ensemble member read and written by filter
will have names ens_in_# adn ens_out_#.

C. The init_conditions/ directory subdirectories ATM_L96 and LAND_L63. Each
contains an ensemble of initial condition files, ens_out_#.nc with # varying
from 1 to 20. There are also initial inflation files for both prior and 
posterior inflation: output_priorinf_mean.nc, output_priorinf_sd.nc,
output_postinf_mean.nc, and output_postinf_sd.nc. 
