#!/bin/bash 

temp=1000 # K
press=10 # 1e6 Pa

lmp_exec=/path/to/lammps/executable

$lmp_exec -in mliap-npt.in \
    -var temp ${temp} \
    -var press ${press}