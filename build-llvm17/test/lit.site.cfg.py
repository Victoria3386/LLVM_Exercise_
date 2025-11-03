import sys

config.llvm_tools_dir = "/usr/lib/llvm-17/bin"
config.llvm_shlib_ext = ".so"
config.llvm_shlib_dir = "/mnt/c/Users/victo/OneDrive/Desktop/llvm-tutor/build-llvm17/lib"

import lit.llvm
# lit_config is a global instance of LitConfig
lit.llvm.initialize(lit_config, config)

# test_exec_root: The root path where tests should be run.
config.test_exec_root = os.path.join("/mnt/c/Users/victo/OneDrive/Desktop/llvm-tutor/build-llvm17/test")

# Let the main config do the real work.
lit_config.load_config(config, "/mnt/c/Users/victo/OneDrive/Desktop/llvm-tutor/test/lit.cfg.py")
