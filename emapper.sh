#!/bin/bash
#SBATCH --job-name=emapper.py
#SBATCH --cpus-per-task=32
#SBATCH --mem=500GB
#SBATCH --nodes=1
#SBATCH --time=7-00:00:00
#SBATCH --output=/projects/health_sciences/bms/biochemistry/dearden_lab/Taylor/Eggnog/final_genome/final_genome.out
#SBATCH --error=/projects/health_sciences/bms/biochemistry/dearden_lab/Taylor/Eggnog/final_genome/final_genome.err
#SBATCH --partition=aoraki

source ~/miniforge3/bin/activate
conda activate eggnog

~/.conda/envs/trinotate/bin/emapper.py \
	-i /weka/users/guhjo98p/velvetworm/source_invest/braker_busco_rerun_2026-05-21_existingbam_v3/braker_clean_etp/braker.aa \
	--output /projects/health_sciences/bms/biochemistry/dearden_lab/Taylor/Eggnog/final_assembly \
	--cpu 32 \
	--scratch_dir /weka/health_sciences/bms/biochemistry/dearden_lab/galta815/tmp \
	--data_dir /projects/health_sciences/bms/biochemistry/dearden_lab/Taylor/Eggnog/data \
	--itype proteins
