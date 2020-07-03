all:
	sed 's/^# /\\newpage\n# /g' Manual.md  > Manual2.md
	sed -i 's/    \*\*PunyInform\*\*//g' Manual2.md
	sed -i 's/toc: true/title: PunyInform\ntoc: true/g' Manual2.md
	sed -i 's/in the first place./in the first place.\n    \\newpage/g' Manual2.md
	pandoc --toc -V documentclass=report  --from=markdown+multiline_tables -H custom.tex Manual2.md -o manual.pdf
