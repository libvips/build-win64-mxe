# MXE will run as many parallel jobs as there are available CPU
# cores. This variable can limit this.
#JOBS := 4

# Print the complete log if the build or download fails.
MXE_VERBOSE := true

# MXE stores intermediate files in the current directory by
# default. Store them in /var/tmp instead to ensure git commands
# are no-op.
MXE_TMP := /var/tmp

# Special flags for compiler.
# Optimise for binary size (-Os).
TARGET_CFLAGS   := -Os -g -gcodeview -fdata-sections -ffunction-sections
TARGET_CXXFLAGS := -Os -g -gcodeview -fdata-sections -ffunction-sections
TARGET_LDFLAGS  := -Wl,--pdb= -Wl,--gc-sections -Wl,-s

# Avoid embedding build-specific paths in PDBs, see:
# https://reproducible-builds.org/docs/build-path/
# https://blog.llvm.org/2019/11/deterministic-builds-with-clang-and-lld.html#getting-to-local-determinism
# https://github.com/mstorsjo/llvm-mingw/issues/368#issuecomment-1711217947
TARGET_CFLAGS   += -gno-codeview-command-line -ffile-compilation-dir=.
TARGET_CXXFLAGS += -gno-codeview-command-line -ffile-compilation-dir=.
TARGET_LDFLAGS  += -Wl,-Xlink=/pdbaltpath:%_PDB%
TARGET_LDFLAGS  += -Wl,-Xlink=/pdbsourcepath:X:/fake/prefix

# Special flags for Rust.
export CARGO_PROFILE_RELEASE_DEBUG         := false
export CARGO_PROFILE_RELEASE_CODEGEN_UNITS := 1
export CARGO_PROFILE_RELEASE_INCREMENTAL   := false
export CARGO_PROFILE_RELEASE_LTO           := true
export CARGO_PROFILE_RELEASE_OPT_LEVEL     := z
export CARGO_PROFILE_RELEASE_PANIC         := abort
export CARGO_PROFILE_RELEASE_TRIM_PATHS    := all

# Install the various PDBs.
INSTALL_PDB := $(true)

# Debug info should be stored in the various PDBs, ensure we strip
# any residual debug info from the libs.
STRIP_LIB := $(true)

# Disable ccache.
MXE_USE_CCACHE := $(false)
