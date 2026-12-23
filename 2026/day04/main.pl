#!/usr/bin/env perl

use warnings;
use strict;

# construct a regex that matches each mod position, freezing known values; grow if
# it fails to match after freezing.

my $total = 0;
my $part2;
while (<>) {
    chomp;
    $part2 .= $_;
    analyze($_);
}
print "$total\n";
$total = 0;
analyze($part2);
print "$total\n";

sub analyze {
    $_ = shift;
    my @tokens = split //;
    my %uniq;
    foreach (@tokens) {
        $uniq{$_} = 1;
    }
    # don't count "?" in set of unique characters
    my $num_chars = keys(%uniq) - 1;
    # The first / smallest size must contain at least one of each uniq character or sufficient ?s
    my @regex;
    my $num_wc = 0;
    my %seen;
    my $pos = 0; # used in both loops!
    do {
        my $char = $tokens[$pos];
        if ($char eq '?') {
            ++$num_wc;
        } else {
            $seen{$char} = 1;
        }
        push @regex, $char;
        ++$pos;
        # ...also need to see #? + #seen = #letters
    } while (($num_wc + keys(%seen)) < $num_chars);

    # now slide this regex, and if it fails to reach the end, add one from @tokens to @regex
    my $fail = 0;
    do {
        my @save_regex = @regex;
        my $len = @regex;
        $fail = 0;
        for (my $i = 0; $i < @tokens; ++$i) {
            my $ri = $i % $len;
            if (($tokens[$i] ne $regex[$ri]) and ($tokens[$i] ne '?') and ($regex[$ri] ne '?')) {
                $fail = 1;
                last;
            }
            # Freeze one of the regex values if @tokens was determined
            if ($tokens[$i] ne '?') {
                $regex[$ri] = $tokens[$i];
            }
        }
        # Reset the wildcards we froze
        @regex = @save_regex;
        if ($fail) {
            # ...add one from the position where we left off
            push @regex, $tokens[$pos];
            ++$pos;
        }
        # ...and try again
    } while ($fail);

    $total += @regex;
}
