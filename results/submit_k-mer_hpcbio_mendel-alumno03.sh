#!/bin/bash

#SBATCH -p hpc-bio-mendel
#SBATCH --chdir=/home/alumno03/lab-python
#SBATCH -J hpc_kmers
#SBATCH -N 1
#SBATCH -n 1
#SBATCH --output=salida_kmers_%j.out
#SBATCH --error=error_kmers_%j.err

module load anaconda/2025.06

time ipython kmers-optimizado-alumno03.ipynb 1000000 6 10 1000 1000 3000
