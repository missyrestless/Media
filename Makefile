all: clean
	Movies/mkslides
	Pictures/mkslides
	./mkreadmes

clean:
	rm -f .DS_Store */.DS_Store */*/.DS_Store

.PHONY : all clean
