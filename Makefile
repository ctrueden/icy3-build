help:
	@echo "Available targets:\n\
		clean  - Delete all build files\n\
		build  - Build Icy 3 from source\n\
		catext - List Icy's installed extensions\n\
		run    - launch Icy!\n\
	"

clean:
	bin/clean.sh

build:
	bin/build.sh

catext:
	bin/catext.sh

run: build
	bin/run.sh

.PHONY: clean build catext run
