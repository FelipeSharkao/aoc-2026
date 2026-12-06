#!/usr/bin/env perl

use strict;
use warnings;

use Cwd qw(realpath);
use File::Basename qw(dirname);
use List::Util qw(none);

use strict;
use warnings;

my $here = dirname(realpath(__FILE__));

open my $input, '<', "$here/input" or die "Can't open input: $!";

my %counts;
while (my $num = <$input>) {
    chomp $num;
    $counts{$num} += 1;
}

my @nums = keys %counts;

my @most_common;
for (0..2) {
    my $max;
    for my $num (@nums) {
        if (
            !defined($max)
            || ($counts{$num} > $counts{$max} && none {$_ == $num} @most_common)
        ) {
            $max = $num
        }
    }
    push @most_common, $max;
}

print 'Most common IDs:', "\n";
for my $it (@most_common) {
    print $it, ' => ', $counts{$it}, "\n"
}
print "\n";

my $mul = $most_common[0] * $most_common[1] * $most_common[2];
print $mul, "\n";
