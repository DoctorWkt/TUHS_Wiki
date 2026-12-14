HUGO_VERSION=v0.172.2
THEME_REMOTE=https://github.com/alex-shpak/hugo-book.git
THEME_VERSION=v0.16.0

.PHONY: build-static-site install-hugo install-theme serve

build-static-site: install-hugo install-theme
	echo 'TODO'
	false

# For testing purposes
serve:
	hugo \
		server --disableFastRender=true --disableLiveReload=true \
		--logLevel debug

install-hugo:
	# Requires the Go SDK to be installed; alternatively, you can download a
	# prebuilt from https://github.com/gohugoio/hugo/releases/tag/v0.172.2
	CGO_ENABLED=0 go install "github.com/gohugoio/hugo@${HUGO_VERSION}"

install-theme:
	git clone --depth=1 --branch "${THEME_VERSION}" "${THEME_REMOTE}" ./themes/hugo-book
