HUGO_VERSION=v0.172.2
THEME_REMOTE=https://github.com/alex-shpak/hugo-book.git
THEME_VERSION=v0.16.0

.PHONY: serve clean

tuhs_wiki.tar.gz: build-static-site.stamp
	tar cvzf $@ public/

build-static-site.stamp: install-hugo.stamp install-theme.stamp
	hugo build
	touch $@

# For testing purposes
serve:
	hugo \
		server --disableFastRender=true --disableLiveReload=true \
		--logLevel debug

install-hugo.stamp:
	# Requires the Go SDK to be installed; alternatively, you can download a
	# prebuilt from https://github.com/gohugoio/hugo/releases/tag/v0.172.2
	CGO_ENABLED=0 go install "github.com/gohugoio/hugo@${HUGO_VERSION}"
	touch $@

install-theme.stamp:
	git clone --depth=1 --branch "${THEME_VERSION}" "${THEME_REMOTE}" ./themes/hugo-book
	touch $@

clean:
	rm -rf *.stamp themes/hugo-book
