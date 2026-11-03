
default: release-53

workaround-on:
	sed -i.bak 's|%\\input|\\input|g' KokkosTutorial_PreTitle.tex
	rm KokkosTutorial_PreTitle.tex.bak

workaround-off:
	sed -i.bak 's|\\input|%\\input|g' KokkosTutorial_PreTitle.tex
	sed -i.bak 's|%%\\input|%\\input|g' KokkosTutorial_PreTitle.tex
	rm KokkosTutorial_PreTitle.tex.bak

release-36:
	latexmk release-36

release-37:
	latexmk release-37

release-40:
	latexmk release-40

release-41:
	latexmk release-41

release-42:
	latexmk release-42

release-43:
	latexmk release-43

kk-release-43:
	pdflatex kk-release-43

release-44:
	latexmk release-44

kk-release-44:
	pdflatex kk-release-44

release-45:
	latexmk release-45

kk-release-45:
	pdflatex kk-release-45

release-46:
	latexmk release-46

kk-release-46:
	pdflatex kk-release-46

release-47:
	latexmk release-47

kk-release-47:
	pdflatex kk-release-47

release-50:
	latexmk release-50

release-51:
	latexmk release-51

kk-release-51:
	pdflatex kk-release-51

release-52:
	latexmk release-52

kk-release-52:
	pdflatex kk-release-52

release-53:
	latexmk release-53

kk-release-53:
	pdflatex kk-release-53

clean:
	latexmk -c
