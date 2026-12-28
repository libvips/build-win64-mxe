PKG             := vips
$(PKG)_WEBSITE  := https://libvips.github.io/libvips/
$(PKG)_DESCR    := A fast image processing library with low memory needs.
$(PKG)_IGNORE   :=
$(PKG)_VERSION  := 8.19.0
$(PKG)_CHECKSUM := a2eb91459bd12bbe25c5a76e186efb410f56291bec4b8939a40f80228c153464
$(PKG)_PATCHES  := $(realpath $(sort $(wildcard $(dir $(lastword $(MAKEFILE_LIST)))/patches/$(PKG)-[0-9]*.patch)))
$(PKG)_GH_CONF  := libvips/libvips/releases,v,,,,.tar.xz
$(PKG)_SUBDIR   := $(PKG)-$(firstword $(subst -, ,$($(PKG)_VERSION)))
$(PKG)_DEPS     := cc meson-wrapper libwebp librsvg glib pango libarchive \
                   libjpeg-turbo tiff lcms libexif libheif \
                   libimagequant highway cgif uhdr libjxl
$(PKG)_TYPE     := source-only

# Common build implementation.
define $(PKG)_BUILD_COMMON
    $(eval export CFLAGS += -O3)
    $(eval export CXXFLAGS += -O3)

    # Normalise debug paths to keep PDBs reproducible.
	$(eval export CFLAGS   += -ffile-prefix-map=../$($(PKG)_SUBDIR)=../libvips)
	$(eval export CXXFLAGS += -ffile-prefix-map=../$($(PKG)_SUBDIR)=../libvips)

    # Always build as shared library, we need
    # libvips-42.dll for the language bindings.
    $(MXE_MESON_WRAPPER) \
        --default-library=shared \
        -Dexamples=false \
        -Dman=false \
        $(if $(IS_INTL_DUMMY), -Dpo=false) \
        -Dtests=false \
        -Dintrospection=disabled \
        $(vips_MESON_OPTS) \
        '$(SOURCE_DIR)' \
        '$(BUILD_DIR)'

    $(MXE_NINJA) -C '$(BUILD_DIR)' -j '$(JOBS)' install
endef
