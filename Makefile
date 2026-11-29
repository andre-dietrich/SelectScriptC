.PHONY: download all test clean compiler sketch lib antlr patch-vm

all: download lib antlr
	lein uberjar

download:
	lein install || true

install: 
	cp target/selectscript-0.1.0-SNAPSHOT-standalone.jar /usr/local/bin/S2c.jar
	echo "#!/bin/bash" > /usr/local/bin/S2c
	echo 'java -jar /usr/local/bin/S2c.jar "$$@"' >> /usr/local/bin/S2c
	chmod a+x /usr/local/bin/S2c

uninstall:
	rm -f /usr/local/bin/S2c.jar
	rm -f /usr/local/bin/S2c

# applies the VM fixes from patches/ to the submodules (until they are merged
# upstream into SandhillSkipper and dynamiC)
patch-vm:
	cd SandhillSkipper/dynamiC; git apply --check ../../patches/dynamiC-*.patch && git apply ../../patches/dynamiC-*.patch || echo "dynamiC: patch already applied or not applicable"
	cd SandhillSkipper; git apply --check ../patches/SandhillSkipper-*.patch && git apply ../patches/SandhillSkipper-*.patch || echo "SandhillSkipper: patch already applied or not applicable"

lib:
	mkdir -p native/linux-x86-64
	cd SandhillSkipper; make lib
	cp SandhillSkipper/libS2.so native/linux-x86-64/

ANTLR_VERSION = 4.13.2
ANTLR_JAR     = $(HOME)/.m2/repository/org/antlr/antlr4/$(ANTLR_VERSION)/antlr4-$(ANTLR_VERSION)-complete.jar

$(ANTLR_JAR):
	mkdir -p $(dir $@)
	curl -fsSL -o $@ https://repo1.maven.org/maven2/org/antlr/antlr4/$(ANTLR_VERSION)/antlr4-$(ANTLR_VERSION)-complete.jar

antlr: $(ANTLR_JAR)
	cd resources; java -jar $(ANTLR_JAR) \
	-visitor -no-listener \
	-package S2 \
	-o ../src/antlr/ \
	-long-messages SelectScript.g4

test: lib
	lein test

clean:
	find . -name "*hs_err_pid*.log" | xargs rm -f
	rm -f native/linux-x86-64/libS2.so
	lein clean
	cd SandhillSkipper; make clean
