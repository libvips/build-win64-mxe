$(PLUGIN_HEADER)

# OpenSlide needs -Dxpath=enabled
# ImageMagick's internal MSVG parser needs -Dpush=enabled -Dsax1=enabled
libxml2_MESON_OPTS = -Dxpath=enabled -Dpush=enabled -Dsax1=enabled

# Patch to ensure the DLL directory is used as libdir
vips_PATCHES := $(vips_PATCHES) \
                $(realpath $(sort $(wildcard $(dir $(lastword $(MAKEFILE_LIST)))/patches/vips-[0-9]*.patch)))

vips_MESON_OPTS = \
    -Dmodules=enabled \
    -Dheif-module=$(if $(IS_HEVC),enabled,disabled) \
    -Djpeg-xl-module=disabled \
    $(if $(findstring graphicsmagick,$(vips-all_DEPS)), -Dmagick-package=GraphicsMagick) \
    -Dpdfium=disabled \
    -Dquantizr=disabled \
    -Dspng=disabled

# https://github.com/libvips/build-win64-mxe/issues/80
tiff_CMAKE_OPTS = -Dzstd=ON

# Override sub-dependencies
tiff_DEPS := $(tiff_DEPS) zstd
tiff_DEPS_SHARED := $(tiff_DEPS)
