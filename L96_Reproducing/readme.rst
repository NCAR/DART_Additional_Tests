This directory provides testing for the DART strongly-coupled DA capability that
uses obs_sequence files that contain sequential prior ensembles. This mechanism can
be used to allow observations from one model to be assimilated by another model.
The test here simulates this process by assimilating observations
in the Lorenz-96 model to generate sequential prior ensembles. It then assimilates
those in the same Lorenz-96 model. Output from the two assimilations should be 
identical if the strongly-coupled framework is working.

A test can be run using the script STRONGLY_COUPLED_TEST.csh. The script requires
setting a relative path to a DART models/lorenz_96/work directory which can be done
by changing the value of FILTER_PATH in the script. The lorenz_96/work directory needs 
to contain all the standard executables compiled with MPI. This can be done
by executing quickbuild.csh in the lorenz_96/work directory. 

The file STRONGLY_COUPLED_TEST_input.nml contains a namelist for setting options
for specific tests. A list of options that have been tested at the time of the commit 
for this file is below. Once options are set in namelist, run the script. It produces 
a file, diff.nc, that is the difference between the output of the original filter
run and the run using the sequential priors from the original run. The following fields
in diff.nc should be all zeros for a successful test: state, state_mean, 
state_postinf_mean, state_postinf_sd, state_priorinf_mean, state_priorinf_sd, state_sd.

When changing options for tests in the namelist, do not change the strings
DO_OUTPUT_SEQUENTIAL, DO_USE_SEQUENTIAL, and OBS_SEQ_EXTENSION which are part of the
testing framework.

The current testing framework could be extended to more realistic large models. Note
that the current framework is using DART's capability to do time advance of low order
models; 10 DA cycles are checked. It should be relatively straightforward to test
for a single cycle, without any advances, in large models. However, significant
additional infrastructure would be required for multiple DA cycle testing.

The default namelist tests a number of DART capabilities including:
1. The bnrhf filter applied to all aspects of the assimilation,
2. Prior inflation flavor 2 with adaptive inflation standard deviation,
3. Posterior inflation flavor 5 with adaptive standard deviation and possible deflation,
4. Covarinace localization via a cutoff,
5. Sampling error correction.

Options that have been successfully tested:
1. Ensemble size,
2. Group filter,
3. All four flavors of prior inflation,
4. All five flavors of posterior inflation (includes relaxation to prior),
5. Updating both mean and spread of inflation for both prior and posterior,
6. Cutoff value and shape,
7. Sorting of obs increments,
8. Binary and ascii obs_sequence files,
9. EAKF and BNRHF,
10. EnKF with and without sorting of obs_increment. Note that the EnKF does NOT
pass the test if different numbers of processes are used for the two filter runs.
The default script used different numbers of PEs so the test will fail for an
ENKF.

The current framework does not test for identity obs. Separate tests show that
identity obs do pass the test. If this needs to be tested again, create an
obs_seq.out file that includes identity observations and substitute it for the
obs_seq.out file in the test directory.

