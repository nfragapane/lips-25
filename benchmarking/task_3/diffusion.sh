#!/usr/bin/bash 

lmp_in=in_diffusion
lmp_exec=/path/to/lammps/executable
s=li7p3s11_2x4x2.dat 
rundir=li7p3s11_400

temperature=400 # K
timesteps=500000 # 500ps

units=metal
system=lips

mkdir -p ${rundir}/NVT
mkdir -p ${rundir}/restart
cp $s ${rundir}

# passing all variables defined above to in_diffusion
$lmp_exec -in ${lmp_in} \
   -var rand $(od -vAn -N4 -td4 < /dev/urandom | sed "s/-//") \
   -var units ${units} \
   -var system ${system} \
   -var structure ${s} \
   -var temperature ${temperature} \
   -var timesteps ${timesteps} \
   -var rundir ${rundir} \
