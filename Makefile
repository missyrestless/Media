all: clean
	Pictures/mkslides
	./mkreadmes

clean:
	rm -f .DS_Store */.DS_Store */*/.DS_Store

.PHONY : all clean
