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
            # what columns share this row?
            push(@{$cols{$row}}, $key);
        }
        ++$col;
    }
    ++$row;
}

sub part1 {
    my $total = 0;
    foreach my $ulc (sort keys %trees) {
        $ulc =~ /^(\d+),(\d+)$/;
        my $r0 = $1;
        my $c0 = $2;
        my $rowx = $rows{$c0};
        # find other trees' rows that share this column
        foreach my $llc (@$rowx) {
            $llc =~ /^(\d+),(\d+)$/;
            my $r1 = $1;
            my $c1 = $2;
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
            $p0 =~ /^(\d+),(\d+)$/;
            my ($p0r, $p0c) = ($1, $2);
            $p1 =~ /^(\d+),(\d+)$/;
            my ($p1r, $p1c) = ($1, $2);
            my ($dr, $dc) = ($p1r - $p0r, $p1c - $p0c);
            my ($q2r, $q2c, $q3r, $q3c);
            if ($dc >= 0) {
                $q2r = $p1r - $dc;
                $q2c = $p1c + $dr;
                next unless defined $trees{"$q2r,$q2c"};
                $q3r = $q2r - $dr;
                $q3c = $q2c - $dc;
            } else {
                $q2r = $p1r + $dc;
                $q2c = $p1c - $dr;
                next unless defined $trees{"$q2r,$q2c"};
                $q3r = $q2r - $dr;
                $q3c = $q2c - $dc;
            }
            next unless defined $trees{"$q3r,$q3c"};
            my $q2 = "$q2r,$q2c";
            my $q3 = "$q3r,$q3c";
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
