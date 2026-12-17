all: clean
	Scripts/Movies/updthumbs
	Scripts/Movies/mkslides
	Scripts/Pictures/mkslides
	./mkreadmes

archive:
	./mkarchive

clean:
	rm -f .DS_Store */.DS_Store */*/.DS_Store

thumbs:
	Scripts/Movies/mkthumbs

.PHONY : all archive clean thumbs
