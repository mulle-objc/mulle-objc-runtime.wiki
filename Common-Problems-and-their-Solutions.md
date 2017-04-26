### Missing Classes or "NSThread" waiting for class "NSObject"

You linked statically and forgot to tell the linker to `--all_load`. So your classes were optimized away by the linker.

