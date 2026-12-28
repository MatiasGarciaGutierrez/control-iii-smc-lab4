# Lab 4 report

Edit the corresponding subquestion in `sections/`. Store figures in `images/`. Build from the repository root with TeX Live and latexmk.

```sh
mkdir -p results/latex-report
(cd report && latexmk -pdf -halt-on-error -outdir=../results/latex-report main.tex)
```

Review `results/latex-report/main.pdf` before copying the finished report to `report/lab4_report.pdf`.
