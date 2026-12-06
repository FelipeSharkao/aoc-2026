#!/usr/bin/env perl

use v5.36;

use List::Util qw(product);

my %counts;
while (<>) {
    chomp;
    $counts{$_}++;
}

my @nums = sort { $counts{$a} <=> $counts{$b} or $a <=> $b } keys %counts;

my @min = @nums[0..2];
my @max = @nums[-3..-1];

say 'Most common IDs:';
say "$_ => $counts{$_}" for (@max);
say 'Multiplication => ', product @max;

say '';

say 'Least common IDs:';
say "$_ => $counts{$_}" for (@min);
say 'Multiplication => ', product @min;
