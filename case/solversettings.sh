### ------- General Information ------- ###

name="Victoria Sun"
computing_id="kqa5se"
csv_file="Case_Info_Template.csv"
mesh_file="optimized_shape_v1.msh.h5"
base_journal="basejournal.jou"
base_dir="/scratch/$computing_id/improve/ansysonrivanna/case"


### ------- Solver Set-up ------- ###
density_or_pressure_based="density" # Valid entries are "density" or "pressure"
turbulence="kw-sst" # Refer to ANSYS manual for variable convention
ideal_gas="no" # Choose for compressible or incompressible flow
courant_number=0.09 # Refer to whatever you want for best practice


### ------- Boundary Conditions ------- ###
# Note: when meshing in the ANSYS Meshing application, use must use the following naming convention
# inlet
inlet_type="pressure-far-field" # pressure-far-field | pressure-inlet | velocity-inlet

# outlet
outlet_type="pressure-outlet" # outflow | pressure-outlet

# symmetry
sym_flag=true # true/false

# vehicle
wall_type="convection" # convection | heat-flux | temperature
material="aluminum" # Refer to ANSYS documentation for valid materials


### ------- Reference Values ------- ###
area=0.0065 # m^2
enthalpy=1736426.35 # Joules?
length=0.997 # m
yplus=1 # unitless


### ------- Automatic Adaption ------- ###
flag=true # true/false
# Note: the default setting in the base .jou file uses the error-based pressure hessian indicator as the adaption criteria.
adapt_frequency=2500 # DO NOT make this a multiple of the total number of iterations


### ------- Solve ------- ###
iterations=9000
save_frequency=$iterations/4


