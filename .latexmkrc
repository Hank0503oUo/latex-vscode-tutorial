# latexmk config: build a PDF via pdflatex, run bibtex, resolve refs automatically
$pdf_mode = 1;          # 1 = pdflatex
$pdflatex = 'pdflatex -interaction=nonstopmode -synctex=1 %O %S';
$bibtex_use = 2;        # run bibtex when needed
$out_dir = 'build';     # keep aux files out of the source folder
$clean_ext = 'synctex.gz bbl run.xml';
