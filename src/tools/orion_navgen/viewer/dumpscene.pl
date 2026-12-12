# Merges orion_navgen's ORION_NAV_DUMP files (base.g.*.txt and base.f.*.txt) into scene.js for viewer.html.
# Usage: perl dumpscene.pl <base> <out scene.js or page.html> <x> <y> <radius> [title] [marker x,y,z;...]
use strict;
use warnings;

my ($base, $out, $px, $py, $radius, $title, $markers) = @ARGV;
die "usage: perl dumpscene.pl <base> <scene.js> <x> <y> <radius> [title] [markers]\n" unless defined $radius;
$title //= 'orion_navgen';
(my $titleJs = $title) =~ s/(['\\])/\\$1/g;

my %tris = map { $_ => [] } qw(terrain building model water magma);
my %floors = map { $_ => [] } qw(floorGround floorRoad floorRoadCandidate floorObject floorWater floorMagma);
my %seen;   # geometry is dumped once per map tile and overlaps at the edges
my @zs;

for my $file (glob("$base.g.*.txt")) {
    open my $fh, '<', $file or die "$file: $!";
    while (<$fh>) {
        my ($kind, $tag, @v) = split;
        next unless @v == 9;
        next if $seen{"$kind @v"}++;
        my $list = $kind eq 'W' ? ($tag == 8 ? 'magma' : 'water')
                 : $tag == 0 ? 'terrain' : ($tag & 3) == 2 ? 'model' : 'building';
        push @{ $tris{$list} }, @v;
        push @zs, $v[2] if $list eq 'terrain';
    }
}



# DUMPSCENE_ROAD=<dir> (and DUMPSCENE_ROAD2=<dir>): the map extractor's -R 1 output; walkable floor cells where that road mask is
# at least half road are drawn as road (ROAD2: as road candidate) instead of as plain floor. DUMPSCENE_MAP: the map id (0).
my %roadFiles;
sub roadAt {
    my ($dir, $x, $y) = @_;
    return 0 unless $dir;
    my $map = $ENV{DUMPSCENE_MAP} || 0;
    my ($ty, $tx) = (int(32 - $x / 533.33333), int(32 - $y / 533.33333));
    my $file = sprintf("%s/maps/%04d_%02d_%02d.rfine", $dir, $map, $ty, $tx);
    unless (exists $roadFiles{$file}) {
        $roadFiles{$file} = undef;
        if (open my $fh, '<:raw', $file) {
            local $/; my $b = <$fh>;
            my (undef, undef, undef, undef, $x0, $y0, $step, $n) = unpack('V4 f3 V', $b);
            $roadFiles{$file} = [$x0, $y0, $step, $n, substr($b, 32)];
        }
    }
    my $t = $roadFiles{$file} or return 0;
    my ($x0, $y0, $step, $n, $grid) = @$t;
    my ($r, $c) = (int(($x0 - $x) / $step), int(($y0 - $y) / $step));
    return 0 if $r < 0 || $c < 0 || $r >= $n || $c >= $n;
    return ord(substr($grid, $r * $n + $c, 1));
}

# DUMPSCENE_STEP=n keeps one floor cell in n along each axis (drawn n times larger), for big areas.
my $step = $ENV{DUMPSCENE_STEP} || 1;
my %kept;
for my $file (glob("$base.f.*.txt")) {
    open my $fh, "<", $file or die "$file: $!";
    while (<$fh>) {
        my (undef, $x, $y, $z, $code, $size) = split;
        if ($step > 1) {
            my $g = $size * $step;
            next if $kept{int($x / $g + 1e5) . "," . int($y / $g + 1e5) . "," . int($z / 0.5) . ",$code"}++;
            $size = $g;
        }
        my $c = $code - 1;
        my $kind = $c & 3;
        my $list = $kind == 1 ? 'floorWater' : $kind == 2 ? 'floorMagma' : ($c & 32) ? 'floorObject' : 'floorGround';
        $list = "floorRoad" if $list eq "floorGround" && ($c & 64);
        $list = "floorRoad" if $list eq "floorGround" && roadAt($ENV{DUMPSCENE_ROAD}, $x, $y) >= 128;
        $list = "floorRoadCandidate" if $list eq "floorGround" && roadAt($ENV{DUMPSCENE_ROAD2}, $x, $y) >= 128;
        push @{ $floors{$list} }, $x, $y, $z, $size;
    }
}

# Jump and drop links: L <kind> start landing.
my %links = map { $_ => [] } qw(linkDrop linkPlay linkJump linkWater linkShortcut);
for my $file (glob("$base.l.*.txt")) {
    open my $fh, "<", $file or die "$file: $!";
    while (<$fh>) {
        my (undef, $kind, @v) = split;
        next unless @v == 6;
        push @{ $links{ $kind & 4 ? "linkShortcut" : $kind == 2 ? "linkWater" : $kind & 3 ? ($kind & 3) == 2 ? "linkWater" : "linkJump" : $kind & 8 ? "linkPlay" : "linkDrop" } }, @v;
    }
}

@zs = sort { $a <=> $b } @zs;
my $cz = @zs ? $zs[int(@zs / 2)] : 0;
my @marks = map { [ split /,/ ] } grep { length } split /;/, ($markers // '');
$cz = $marks[0][2] if @marks;  # centre on the first marker's height (a cave under a mountain)

sub nums { join ',', map { sprintf('%.2f', $_) + 0 } @{ $_[0] } }

my $data = "window.SCENE = {\n";
$data .= "  title: '$titleJs', center: [$px, $py, $cz], radius: $radius,\n";
$data .= "  markers: [" . join(",", map { "[" . join(",", @$_) . "]" } @marks) . "],\n";
$data .= "  tris: {\n" . join(",\n", map { "    $_: [" . nums($tris{$_}) . "]" } sort keys %tris) . "\n  },\n";
$data .= "  floors: {\n" . join(",\n", map { "    $_: [" . nums($floors{$_}) . "]" } sort keys %floors) . "\n  },\n";
# DUMPSCENE_TRACE=<file>: Orion's ORION_TRACE (R = a planned route, P x y z kind = its points, T x y z = where we walked).
my (@routes, @walked, @routePts);
if (my $trace = $ENV{DUMPSCENE_TRACE}) {
    open my $fh, "<", $trace or die "$trace: $!";
    while (<$fh>) {
        my ($t, @v) = split;
        next unless defined $t;
        if ($t eq "R") { push @routes, []; }
        elsif ($t eq "P" && @routes) { push @{ $routes[-1] }, @v[0 .. 2]; push @routePts, [@v[0 .. 2], $v[3] // 0]; }
        elsif ($t eq "T") { push @walked, @v[0 .. 2]; }
    }
}
my (@takeoffs, @runups);
for my $p (@routePts) { push @{ $p->[3] == 1 ? \@takeoffs : $p->[3] == 2 ? \@runups : [] }, @$p[0 .. 2]; }
$data .= "  route: { planned: [" . join(", ", map { "[" . nums($_) . "]" } @routes) . "], walked: [" . nums(\@walked) . "], takeoffs: [" . nums(\@takeoffs) . "], runups: [" . nums(\@runups) . "] },\n";
$data .= "  links: {\n" . join(",\n", map { "    $_: [" . nums($links{$_}) . "]" } sort keys %links) . "\n  },\n";
$data .= "};\n";

# A .html output gets the viewer with the scene inside it (one file to open anywhere); otherwise just the scene.js.
if ($out =~ /\.html$/i) {
    (my $dir = __FILE__) =~ s{[^/\\\\]*$}{};
    open my $vh, "<", "${dir}viewer.html" or die "viewer.html: $!";
    local $/; my $page = <$vh>; close $vh;
    $page =~ s{<script src="scene.js"></script>}{<script>\n$data</script>};
    $data = $page;
}
open my $js, ">", $out or die "$out: $!";
print $js $data;
close $js;
printf "%s: %d terrain, %d building, %d model, %d water tris; %d floor cells\n", $out,
    map({ scalar(@{ $tris{$_} }) / 9 } qw(terrain building model water)),
    (scalar(@{ $floors{floorGround} }) + scalar(@{ $floors{floorRoad} }) + scalar(@{ $floors{floorRoadCandidate} }) + scalar(@{ $floors{floorObject} }) + scalar(@{ $floors{floorWater} }) + scalar(@{ $floors{floorMagma} })) / 4;
