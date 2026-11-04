#!/bin/bash
#SBATCH --job-name=subgenomes_Ragtag1	# Job name
#SBATCH --partition=batch		# Partition name (batch, highmem_p, or gpu_p)
#SBATCH --ntasks=1			# Run job in single task, by default using 1 CPU core on a single node
#SBATCH --cpus-per-task=24	 	# CPU core count per task, by default 1 CPU core per task
#SBATCH --mem=80G			# Memory per node (30GB); by default using M as unit
#SBATCH --time=48:00:00              	# Time limit hrs:min:sec or days-hours:minutes:seconds
#SBATCH --output=%x_%j.out		# Standard output log, e.g., testBowtie2_12345.out
#SBATCH --error=%x_%j.err		# Standard error log, e.g., testBowtie2_12345.err
#SBATCH --mail-user=cl56619@uga.edu    # Where to send mail
#SBATCH --mail-type=BEGIN,END,FAIL          	# Mail events (BEGIN, END, FAIL, ALL)


cd /scratch/cl56619/kalanchoe
# ml RagTag/2.0.1-foss-2022a

# ragtag.py scaffold -u Data/KlaxifloraFTBG2000359A/v3.1/assembly/KlaxifloraFTBG2000359A_699_v3.0.fa Results/kda_sub1.fa \
# -o Results/ragtag_round1/kda.sub1.r1

# ragtag.py scaffold -u Data/KlaxifloraFTBG2000359A/v3.1/assembly/KlaxifloraFTBG2000359A_699_v3.0.fa Results/kda_sub2.fa \
# -o Results/ragtag_round1/kda.sub2.r1

# ragtag.py scaffold -u Data/KlaxifloraFTBG2000359A/v3.1/assembly/KlaxifloraFTBG2000359A_699_v3.0.fa Results/kda_sub3.fa \
# -o Results/ragtag_round1/kda.sub3.r1

# ragtag.py scaffold -u Data/KlaxifloraFTBG2000359A/v3.1/assembly/KlaxifloraFTBG2000359A_699_v3.0.fa Results/kda_sub4.fa \
# -o Results/ragtag_round1/kda.sub4.r1

# ml purge
ml QUAST/5.2.0-foss-2022a
cd /scratch/cl56619/kalanchoe/Results/ragtag_round1/

quast kda.sub1.r1.fa
quast kda.sub2.r1.fa
quast kda.sub3.r1.fa
quast kda.sub4.r1.fa

ml purge
ml BUSCO/5.5.0-foss-2022a

busco -c 48 -m genome -i kda.sub1.r1.fa -o kda.sub1.r1.fa.busco -l embryophyta_odb10
busco -c 48 -m genome -i kda.sub2.r1.fa -o kda.sub2.r1.fa.busco -l embryophyta_odb10
busco -c 48 -m genome -i kda.sub3.r1.fa -o kda.sub3.r1.fa.busco -l embryophyta_odb10
busco -c 48 -m genome -i kda.sub4.r1.fa -o kda.sub4.r1.fa.busco -l embryophyta_odb10
