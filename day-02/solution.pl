#!/usr/bin/env perl

use v5.36;

my @WAYPOINTS = qw(r o y g b v);

my %waypoint_to_idx;
$waypoint_to_idx{$WAYPOINTS[$_]} = $_ for (0..$#WAYPOINTS);

my @instrs;
my %counts;
for (<>) {
    chomp;
    for (split //) {
        push(@instrs, $_);
        $counts{$_}++;
    }
}

say 'Traveled distance: ', distance(\@instrs);

my @best_instrs = sort { best_order($a) <=> best_order($b) } @instrs;

say 'Best distance: ', distance(\@best_instrs);

sub distance {
    my $instrs = shift;
    my $dis = 0;

    for (@{$instrs}) {
        my $step = $waypoint_to_idx{$_} - ($dis % @WAYPOINTS);
        $step += @WAYPOINTS if $step <= 0;
        $dis += $step;
    }

    return $dis;
}

sub best_order {
    my $ch = shift;
    return (@WAYPOINTS - $waypoint_to_idx{$ch}) % @WAYPOINTS
}
