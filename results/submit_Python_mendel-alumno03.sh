#!/bin/bash

#SBATCH --job-name=hpc_python
#SBATCH -p hpc-bio-mendel
#SBATCH --chdir=/home/alumno03/lab-python
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=1
#SBATCH --output=salida_python_%j.out
#SBATCH --error=error_python_%j.err

module load anaconda/2025.06

echo "EJECUCIÓN CON 10^7 ELEMENTOS"

time ipython reduc-operation-alumno03.ipynb 10000000

echo "EJECUCIÓN CON 10^8 ELEMENTOS" 

time ipython reduc-operation-alumno03.ipynb 100000000

