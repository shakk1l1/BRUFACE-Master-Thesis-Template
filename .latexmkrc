$pdf_mode = 1;
$bibtex_use = 2;
$out_dir = 'Build';
$aux_dir = 'Build';
$ENV{'TEXINPUTS'} = './Style//:' . ($ENV{'TEXINPUTS'} || '');

# Create the Build directory if it does not exist yet.
system("mkdir -p Build");
