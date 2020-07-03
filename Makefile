all:
	pandoc --from=markdown+multiline_tables -H custom.tex Manual.md -o manual.pdf
