all: clean
	Scripts/Movies/mkslides
	Scripts/Pictures/mkslides
	./mkreadmes

archive:
	./mkarchive

clean:
	rm -f .DS_Store */.DS_Store */*/.DS_Store

.PHONY : all archive clean
