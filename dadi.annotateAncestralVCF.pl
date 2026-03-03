#!/bin/perl
use v5.10;
use warnings;
no warnings 'experimental';
use strict;

# will add annotation of ancestral state to VCF
# assumes the first two individuals in VCF are the outgroups
# if both have the same genotype, it will add that as the ancestral state
# if they have different states or any is missing, will skip line
# will also skip SNPs with > 2 alleles

my $infoAdded = 0;
my $ancestralAllele;

while(<>){

	if(/^\#/){
		if(/^##INFO/ && $infoAdded == 0){
			print "##INFO=<ID=AA,Number=1,Type=String,Description=\"Ancestral allele\">\n";
			print $_;
			$infoAdded = 1;
		}
		else{
			print $_;
		}

	}
	else{
		next unless /./;
		my @fields = split /\t/,$_;
		my @aalleles = split /,/,$fields[4];
		# skip triallelic + outgroups with different genotypes
		if(scalar @aalleles > 1 || $fields[9] ne $fields[10]){
			next;
		}
		else{
			$ancestralAllele = "";
			given($fields[9]){
				when('0/0'){ $ancestralAllele = $fields[3];}
				when('0/1'){ next;}
				when('./.'){ next;}
				when('1/1'){$ancestralAllele = $fields[4];}
				default{die "ERROR: unknown genotype on line $_";}
			}

		}

		# print line with ancestral state
		$fields[7] .= ";AA=$ancestralAllele";
		local $" = "\t";
		print "@fields";
	}
}
