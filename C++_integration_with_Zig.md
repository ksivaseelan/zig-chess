High-level Architecture of the Zig + C++ Chess Project

## Overview

This project integrates a C++ chess library with Zig code through a C++ wrapper layer, allowing Zig to leverage existing chess logic while maintaining Zig's performance and safety benefits.

## Build System Flow (`build.zig`)

### Core Build Configuration

- **Target & Optimization**: Uses Zig's standard options for cross-compilation and optimization levels
- **Executable**: Creates `zig_with_chess-library_cpp` that starts from Zig's `main.zig`

### C++ Integration Strategy

#### 1. **C++ Standard Library Linking**

```zig ziggin_chess/build.zig#L10-11
exe.linkSystemLibrary("c");
exe.linkSystemLibrary("c++");
```

Links against both C and C++ standard libraries, essential for any C++ code compilation.

#### 2. **C++ Source Compilation**

```zig ziggin_chess/build.zig#L25-29
exe.addCSourceFile(.{
    .file = b.path("src/chess_wrapper.cpp"),
    .flags = cflags,
});
```

Compiles the C++ wrapper file with specific flags:

- `-fno-sanitize=undefined`: Disables undefined behavior sanitization (common for C++ interop)
- `-std=c++17`: Enforces C++17 standard (required by the chess library)

#### 3. **Include Path Management**

```zig ziggin_chess/build.zig#L33-37
exe.addIncludePath(b.path("../chess-library/include"));
exe.addIncludePath(b.path("src"));
```

Sets up two critical include directories:

- **Chess library headers**: `../chess-library/include` contains the original C++ chess library
- **Wrapper headers**: `src/` contains `chess_wrapper.h` which provides C-compatible interfaces

## File Architecture

### Zig Side

- **`src/main.zig`**: Primary Zig application entry point
- **`src/chess_wrapper.h`**: C header file declaring the C-compatible interface that Zig can call

### C++ Bridge Layer

- **`src/chess_wrapper.cpp`**: C++ implementation that:
  - Includes the actual C++ chess library headers
  - Provides C-style functions that Zig can call
  - Handles C++ object lifecycle management
  - Translates between C++ types and C types

### External Dependencies

- **`../chess-library/include/`**: Contains the original C++ chess library headers
- The actual chess library implementation (likely in `../chess-library/src/` or similar)

## Why This Architecture Works

1. **Language Boundary Management**: C++ and Zig have different ABIs and memory models. The C wrapper acts as a stable interface layer.

2. **Type Safety**: Zig can only safely call C functions, so the C++ wrapper exposes C-style functions that internally use C++ objects.

3. **Build Integration**: Zig's build system can compile C++ code directly, eliminating the need for separate build systems or pre-compiled libraries.

4. **Path Independence**: Using relative paths (`../chess-library`) makes the project portable while keeping the chess library as a separate dependency.

## Runtime Flow

1. Zig's `main.zig` calls C functions declared in `chess_wrapper.h`
2. These C functions are implemented in `chess_wrapper.cpp` using the actual C++ chess library
3. The C++ library performs chess operations and returns results through the C interface
4. Zig receives the results in a format it can safely use
