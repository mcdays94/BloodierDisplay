BLOOD ?= blood
# Lets Blood download the version package.blood pins. Set to 0 to refuse.
export BLOOD_TOOLCHAIN_AUTO ?= 1
export MACOSX_DEPLOYMENT_TARGET := 15.0
# Crash messages without file names and line numbers. They took 79 KB.
# For a message that names the line: make build SLIM=
SLIM ?= --strip-blame
APP := target/BloodierDisplay.app
BIN := $(APP)/Contents/MacOS/bloodier
ICON := $(APP)/Contents/Resources/Spill.icns
SET := target/Spill.iconset
PNGCRUSH := $(shell xcrun --find pngcrush 2>/dev/null)

.PHONY: all check test build verify package measure
all: build

check:
	$(BLOOD) check
	$(BLOOD) lint
	cd mac && $(BLOOD) check && $(BLOOD) lint
	cd tests && $(BLOOD) check && $(BLOOD) lint

test:
	$(BLOOD) test

# Render each pixel size once. Preserve all Retina sizes and the colour profile.
$(ICON): mac/Spill.svg mac/icon.blood mac/package.blood Makefile
	@mkdir -p $(@D) $(SET)
	@set -e; for size in 16 32 64 128 256 512 1024; do \
		sips -s format png -z $$size $$size $< --out target/spill-raw.png >/dev/null; \
		if test -n "$(PNGCRUSH)"; then \
			"$(PNGCRUSH)" -q -reduce target/spill-raw.png target/spill-packed.png; \
			mv target/spill-packed.png target/spill-raw.png; \
		fi; \
		case $$size in 16|32|128|256|512) cp target/spill-raw.png "$(SET)/icon_$${size}x$${size}.png" ;; esac; \
		half=$$((size / 2)); \
		case $$half in 16|32|128|256|512) cp target/spill-raw.png "$(SET)/icon_$${half}x$${half}@2x.png" ;; esac; \
	done
	@rm -f target/spill-raw.png
	$(BLOOD) run mac/icon.blood -- $(SET) $@

build: $(ICON)
	mkdir -p $(APP)/Contents/MacOS
	plutil -lint mac/Info.plist
	cp mac/Info.plist $(APP)/Contents/Info.plist
	$(BLOOD) build bloodier.main --release --opt=z --lto=full $(SLIM) -o $(BIN)
	codesign --force --sign - $(APP)
	@if ! test "$(BIN)" -ef target/bloodier; then ln -f "$(BIN)" target/bloodier; fi

verify: check test build
	codesign --verify --strict $(APP)
	test "$$(plutil -extract CFBundleExecutable raw $(APP)/Contents/Info.plist)" = "$(notdir $(BIN))"
	test "$$($(BIN) --version)" = "BloodierDisplay $$(plutil -extract CFBundleShortVersionString raw $(APP)/Contents/Info.plist)"
	test "$$(plutil -extract CFBundleIconFile raw $(APP)/Contents/Info.plist)" = "$(notdir $(ICON))"
	@set -e; dir=$$(mktemp -d); test -n "$$dir"; trap 'rm -rf "$$dir"' EXIT; \
		iconutil -c iconset $(ICON) -o "$$dir/readback.iconset"; \
		for file in $(SET)/*.png; do test -s "$$dir/readback.iconset/$${file##*/}"; done
	cd tests && BLOOD_NO_VERDICT_CACHE=1 $(BLOOD) test --show-output

package: verify
	@set -e; version=$$(plutil -extract CFBundleShortVersionString raw $(APP)/Contents/Info.plist); \
		zip="BloodierDisplay-$$version.zip"; rm -f "target/$$zip"; \
		ditto -c -k --keepParent $(APP) "target/$$zip"; \
		cd target; shasum -a 256 "$$zip" | tee "$$zip.sha256"

measure: build
	stat -f '%z bytes  %N' $(BIN) $(ICON)
	du -sh $(APP)
	/usr/bin/time -l target/bloodier layout
	/usr/bin/time -l target/bloodier menu --count
