all:
	sed 's/^# /\\newpage\n# /g' Manual.md  > Manual2.md
	sed -i 's/\*\*Puny/<!--\n\*\*Puny/g' Manual2.md
	sed -i 's/first place./first place.\n-->/g' Manual2.md
	pandoc --metadata-file=custom.yaml --toc -V documentclass=report  --from=markdown+multiline_tables -H custom.tex Manual2.md -o manual.pdf
