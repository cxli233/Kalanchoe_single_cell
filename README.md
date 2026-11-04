# Kalanchoe_single_cell
Scripts for Kalanchoe genomics and single cell RNA-seq 

How to cite:   
* A preprint will be posted soon. 

## Genome assembly 
* `kda_hifiasm_all.sh` runs [hifiasm](https://github.com/chhylp123/hifiasm) to generate the contig level assembly.
* `kda_hifiasm_all.sh` also runs [Quast](https://github.com/ablab/quast) and [BUSCO](https://busco.ezlab.org/) for the QC of contig level assembly.
* `subs_ragtag1.sh` runs [RagTag](https://github.com/malonge/RagTag) to scaffold contigs into pseudo-chromosomes.    

## Single cell RNA-seq (Illumina Single Cell RNA-seq, formerly Fluent BioSciences PIPseq)

* `kda_starsolo_*.sh` use [starsolo](https://github.com/alexdobin/STAR/blob/master/docs/STARsolo.md) to generate cell/gene matrix.
* `kda_leaf_pipseq2.Rmd` filters cells and generates visualizations.
* `Check_exp_sc.Rmd` generates visualizations.

## Phylogenetic analyses 

* [BLAST-Align-Tree](https://github.com/steinbrennerlab/blast-align-tree/tree/main) workflow was used to produce phylogeny of WUS/WOX family proteins. 
* `GeneTrees.Rmd` generates tree visualization using the [ggtree package](https://github.com/YuLab-SMU/ggtree)
  
