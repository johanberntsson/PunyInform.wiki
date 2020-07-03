all:
	sed 's/^# /\\newpage\n# /g' Manual.md  > Manual2.md
	pandoc --from=markdown+multiline_tables -H custom.tex Manual2.md -o manual.pdf
