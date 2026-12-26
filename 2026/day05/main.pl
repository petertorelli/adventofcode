#!/usr/bin/env perl

use warnings;
use strict;
use List::Util 'sum';

my $test_input = "[9] [*9] [/2] [1->9] [oct] [bksp]";
$test_input = "[0->4] [/2] [oct] [8] [*7] [1->9] [*6] [bksp] [9]";

my @operands = split " ", $test_input;
my %global;

sub apply {
    my ($current, $op) = @_;
    if ($op =~ /\[(\d)\]/) { # append
        $current = ($current == 0) ? $1 : $current.$1;
    } elsif ($op =~ /\[\*(\d)\]/) { # multiply
        $current *= $1;
    } elsif ($op =~ /\[\/(\d)\]/) { # divide
        $current = int($current / $1);
    } elsif ($op =~ /\[(\d)->(\d)\]/) { # replace
        my ($a, $b) = ($1, $2);
        $current =~ s/$a/$b/g;
    } elsif ($op =~ /\[oct\]/) { # octal
        $current = sprintf("%o", $current);
    } elsif ($op =~ /\[bksp\]/) { # shift right (or 0)
        $current = int($current / 10);
    } else {
        die "Unknown opcode: $op\n";
    }
    return $current;
}

sub process {
    my @inputs = @_;
    my %outputs;
    foreach my $input (@inputs) {
        foreach my $op (@operands) {
            my $val = apply($input, $op);
            if (length($val) < 5) {
                unless (defined $global{$val}) {
                    $outputs{$val} = 1;
                    $global{$val} = 1;
                }
            }
        }
    }
    return %outputs;
}

sub part1 {
    %global = ();
    my %outputs = ('0' => 1);
    my $i = 1;
    do {
        ++$i;
        %outputs = &process(keys %outputs);
    } while ($i < 4);
    print "Total ".sum(keys %global)."\n";
}

sub part2 {
    %global = ();
    my %outputs = ('0' => 1);
    do {
        %outputs = &process(keys %outputs);
    } while (keys %outputs > 0);

    my $total = 0;
    foreach (keys %global) {
        $total += $_;
    }
    print "Total ".sum(keys %global)."\n";
}

part1;
part2;
