#!/usr/bin/env perl

package jg_dev::csv_tools::util;

use v5.12; use warnings;
use Exporter qw( import );
use jg_dev::util::string qw(
	trim
	proper_case
);

our ($csv,
     $headers);

our @EXPORT_OK = qw(
	field
    clone
);

sub clone {
    ($csv, $headers) = @_;
}

sub field {
	my ($request) = @_;
	my $idx = idx($request);	
	my @fields = $csv->fields();

	return "" if uc $fields[$idx] eq "ANON";

	return $csv->is_quoted($idx) ?
	"\"" . trim(proper_case($fields[$idx])) . "\"" :
	trim(proper_case($fields[$idx]));
}

sub idx {
	my ($request) = @_;

	foreach my $idx (keys @{ $headers }) {
		return "$idx" if $headers->[$idx] =~ /$request/;
	}

	# Die if requested header doesn't exist
	die "$request headers field doesn't exist\n"; 
}

1;
