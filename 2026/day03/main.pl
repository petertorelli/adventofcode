#!/usr/bin/env perl

use warnings;
use strict;

my %rows;
my %cols;
my %trees;

my $row = 0;
my $col = 0;

while (<>) {
    chomp;
    $col = 0;
    foreach (split(//, $_)) {
        if ($_ eq '#') {
            my $key = "$row,$col";
            $trees{$key} = 1;
            # what rows share this column?
            push(@{$rows{$col}}, $key);
        }
        ++$col;
    }
    ++$row;
}

sub part1 {
    my $total = 0;
    foreach my $ulc (sort keys %trees) {
        my ($r0, $c0) = split(',', $ulc);
        my $rowx = $rows{$c0};
        foreach my $llc (@$rowx) {
            my ($r1, $c1) = split(',', $llc);
            next if $r0 == $r1 && $c0 == $c1;
            next if $r1 <= $r0;
            my $w = $r1 - $r0;
            my $urc = $r0 . "," . ($c0 + $w);
            my $lrc = $r1 . "," . ($c0 + $w);
            next unless defined $trees{$urc};
            next unless defined $trees{$lrc};
            ++$total;
        }
    }
    return $total;
}

sub part2 {
    my $total = 0;
    my %seen;
    foreach my $p0 (keys %trees) {
        foreach my $p1 (keys %trees) {
            next if $p0 eq $p1;
            my ($p0r, $p0c) = split(',', $p0);
            my ($p1r, $p1c) = split(',', $p1);
            my ($dr, $dc) = ($p1r - $p0r, $p1c - $p0c);
            my ($q2r, $q2c, $q3r, $q3c);
            if ($dc >= 0) {
                $q2r = $p1r - $dc;
                $q2c = $p1c + $dr;
            } else {
                $q2r = $p1r + $dc;
                $q2c = $p1c - $dr;
            }
            my $q2 = "$q2r,$q2c";
            next unless defined $trees{$q2};
            $q3r = $q2r - $dr;
            $q3c = $q2c - $dc;
            my $q3 = "$q3r,$q3c";
            next unless defined $trees{$q3};
            my $key = join(",", sort(($p0, $p1, $q2, $q3)));
            next if defined $seen{$key};
            $seen{$key} = 1;
            ++$total;
        }
    }
    return $total;
}

print("Part 1: ", part1(), "\n");
print("Part 2: ", part2(), "\n");
