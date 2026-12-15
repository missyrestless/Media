all: clean
	./mkreadmes
	Pictures/mkslides

clean:
	rm -f .DS_Store */.DS_Store */*/.DS_Store

.PHONY : all clean
