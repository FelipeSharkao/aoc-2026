#!/usr/bin/env perl

use v5.36;

my $iota = 0;
my %WAYPOINTS = (
    r => $iota++,
    o => $iota++,
    y => $iota++,
    g => $iota++,
    b => $iota++,
    v => $iota++,
);
my $CHARS = $iota;

sub move {
    my $dis = shift;
    my $ch  = shift;

    my $step = $WAYPOINTS{$ch} - ($dis % $CHARS);
    $step += $CHARS if $step <= 0;

    return $dis + $step;
}

my $dis = 0;

for (<>) {
    chomp;
    $dis = move $dis, $_ for (split //);
}

say "Traleved distance: $dis";
