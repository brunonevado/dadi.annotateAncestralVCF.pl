This perl script will add annotation of ancestral state to VCF.  
It expects a VCF file where the first two individuals in VCF are the outgroup samples.  
If both outgroup samples have the same genotype, it will add that as the ancestral state to the SNP record.  
If the two outgroups have different states or any is missing the SNP is not reported.  
It will also skip SNPs with > 2 alleles.  
The resulting VCF file can be used with dadi-cli (https://github.com/dadi/cli) to generate a polarized SFS with the -polarized option.  

Usage: dadi.annotateAncestralVCF.pl input.vcf > output.Wancestral.vcf


