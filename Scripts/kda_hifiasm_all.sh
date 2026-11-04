#!/bin/bash
#SBATCH --job-name=kda_hifiasm_ALL       # Job name (testBowtie2)
#SBATCH --partition=batch               # Partition name (batch, highmem_p, or gpu_p)
#SBATCH --ntasks=1                      # Run job in single task, by default using 1 CPU core on a single node
#SBATCH --cpus-per-task=48              # CPU core count per task, by default 1 CPU core per task
#SBATCH --mem=80G                       # Memory per node (4GB); by default using M as unit
#SBATCH --time=20:00:00                 # Time limit hrs:min:sec or days-hours:minutes:seconds
#SBATCH --export=NONE                   # Do not export any user’s explicit environment variables to compute node
#SBATCH --output=%x_%j.out              # Standard output log, e.g., testBowtie2_12345.out
#SBATCH --error=%x_%j.err               # Standard error log, e.g., testBowtie2_12345.err
#SBATCH --mail-user=cl56619@uga.edu    # Where to send mail
#SBATCH --mail-type=ALL                 # Mail events (BEGIN, END, FAIL, ALL)

ml hifiasm/0.19.9-GCCcore-12.2.0

cd /scratch/cl56619/kalanchoe
cd Results/hifiasm_all/

hifiasm -o kda_hifiasm_all_20240913 -t 48 /scratch/cl56619/kalanchoe/Data/fastq/kda_reads.fastq

awk '/^S/{print ">"$2;print $3}' kda_hifiasm_all_20240913.bp.hap1.p_ctg.gfa > kda_hifiasm_all_20240913.bp.hap1.p_ctg.fa
awk '/^S/{print ">"$2;print $3}' kda_hifiasm_all_20240913.bp.hap2.p_ctg.gfa > kda_hifiasm_all_20240913.bp.hap2.p_ctg.fa
awk '/^S/{print ">"$2;print $3}' kda_hifiasm_all_20240913.bp.p_ctg.gfa > kda_hifiasm_all_20240913.bp.p_ctg.fa

ml purge
ml QUAST/5.2.0-foss-2022a

quast kda_hifiasm_all_20240913.bp.hap1.p_ctg.fa > assembly_stats.h1.txt
quast kda_hifiasm_all_20240913.bp.hap2.p_ctg.fa > assembly_stats.h2.txt
quast kda_hifiasm_all_20240913.bp.p_ctg.fa > assembly_stats.p.txt

ml purge
ml BUSCO/5.5.0-foss-2022a

busco -c 48 -m genome -i kda_hifiasm_all_20240913.bp.hap1.p_ctg.fa -o kda_hifiasm_all_20240913.bp.hap1.busco -l embryophyta_odb10
busco -c 48 -m genome -i kda_hifiasm_all_20240913.bp.hap2.p_ctg.fa -o kda_hifiasm_all_20240913.bp.hap2.busco -l embryophyta_odb10
busco -c 48 -m genome -i kda_hifiasm_all_20240913.bp.p_ctg.fa -o kda_hifiasm_all_20240913.bp.p.busco -l embryophyta_odb10
