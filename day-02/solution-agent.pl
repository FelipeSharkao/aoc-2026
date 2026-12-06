#!/usr/bin/env perl

use v5.36;

my @WAYPOINTS = qw(r o y g b v);
my $COUNT = @WAYPOINTS;

my %waypoint_to_idx;
@waypoint_to_idx{@WAYPOINTS} = 0..$#WAYPOINTS;

my @instrs;
my %counts;
for (<>) {
    chomp;
    for (split //) {
        push @instrs, $_;
        $counts{$_}++;
    }
}

say 'Traveled distance: ', distance(\@instrs);

my @best_instrs = sort { best_order($a) <=> best_order($b) } @instrs;

say 'Best distance: ', distance(\@best_instrs);

sub distance ($instrs) {
    my $dis = 0;
    for (@{$instrs}) {
        $dis += ($waypoint_to_idx{$_} - $dis) % $COUNT || $COUNT;
    }
    return $dis;
}

sub best_order ($ch) {
    return ($COUNT - $waypoint_to_idx{$ch}) % $COUNT;
}
