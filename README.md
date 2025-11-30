# Polyglot Learning Lab

A multi-language learning workspace for practicing languages, DSA problems, and small projects.

**Languages included:** C, C++, Java, Python, JavaScript, Dart, Go, Ruby, Rust, Kotlin, Swift, SQL

## What's inside

* Organized folders for each language
* Beginner DSA templates per language
* `generate_problem.sh` scaffolder to create language-specific problem files
* VS Code workspace (`.vscode/polyglot.code-workspace`)
* `Dockerfile` and `docker-compose.yml` to run an environment with all runtimes
* Build scripts for each language and a `build_all.sh`
* `100_problems_index.md` — list of 100 DSA problems and links to where to add solutions

## How to use

1. Clone or copy repository files to your local machine
2. Install VS Code recommended extensions listed below
3. Use `./generate_problem.sh "01_two_sum" "Two Sum"` to scaffold a problem across all languages
4. Build and run per-language with `scripts/build_<lang>.sh` or use `./build_all.sh`
5. To run in Docker: `docker-compose up --build` (requires Docker installed)

## VS Code Recommended Extensions

* C/C++ (ms-vscode.cpptools)
* CMake Tools (ms-vscode.cmake-tools)
* Python (ms-python.python)
* Java Extension Pack (vscjava.vscode-java-pack)
* Go (golang.go)
* Dart (Dart-Code.dart-code) and Flutter (Dart-Code.flutter)
* Ruby (rebornix.ruby or wingrunr21.vscode-ruby)
* Rust Analyzer (matklad.rust-analyzer)
* Kotlin (MathiasFranze.kotlin)
* Swift (KhoaPham.vscode-swift-development-environment)
* SQL Tools (mtxr.sqltools)
* ESLint, Prettier, GitLens (optional)

## Project Structure

```
polyglot-learning-lab-extended/
├── C/              (basics/, dsa/)
├── Cpp/            (basics/, dsa/)
├── Java/           (basics/, dsa/, projects/)
├── Python/         (basics/, dsa/, projects/)
├── JavaScript/     (basics/, dsa/, projects/)
├── Dart/           (basics/, dsa/, projects/)
├── Go/             (basics/, dsa/, projects/)
├── Ruby/           (basics/, dsa/, projects/)
├── Rust/           (basics/, dsa/, projects/)
├── Kotlin/         (basics/, dsa/, projects/)
├── Swift/          (basics/, dsa/, projects/)
├── SQL/            (schema/, queries/)
├── scripts/        (build_*.sh, build_all.sh)
├── Problems/       (scaffolded DSA problems)
├── .vscode/
├── Dockerfile
├── docker-compose.yml
├── generate_problem.sh
├── 100_problems_index.md
└── README.md
```

## Getting Started

### Prerequisites

* Node.js 14+ (for JavaScript)
* Python 3.7+
* Java 11+ (JDK)
* Go 1.13+
* Dart SDK
* Ruby 2.5+
* C/C++ compiler (gcc/g++)
* Rust (for Rust projects)
* Kotlin compiler
* Swift (for Swift projects)
* Docker (optional, for containerized environment)

### Running Examples

**Python:**
```bash
python Python/basics/hello.py
```

**JavaScript:**
```bash
node JavaScript/basics/hello.js
```

**Java:**
```bash
cd Java/basics && javac Hello.java && java Hello
```

**Go:**
```bash
go run Go/basics/hello.go
```

**Dart:**
```bash
dart Dart/basics/hello.dart
```

**Ruby:**
```bash
ruby Ruby/basics/hello.rb
```

**C:**
```bash
gcc C/basics/hello.c -o hello && ./hello
```

**C++:**
```bash
g++ Cpp/basics/hello.cpp -o hello && ./hello
```

## Scaffolding DSA Problems

The `generate_problem.sh` script creates template files for all supported languages:

```bash
./generate_problem.sh "01_two_sum" "Two Sum"
```

This creates a `Problems/01_two_sum/` directory with boilerplate files for:
* C, C++, Java, Python, JavaScript, Dart, Go, Ruby, Rust, Kotlin, Swift, SQL

## Building with Docker

```bash
docker-compose up --build
```

This creates a container with all language runtimes pre-installed.

## Tips

* Use `.gitignore` to exclude compiled binaries, dependencies, and OS files
* Add screenshots to `assets/screenshots/` and reference them in README using relative links
* Check `100_problems_index.md` for a curated list of 100 classic DSA problems
* Each language folder follows the same structure: `basics/`, `dsa/`, `projects/`

## Contributing

Feel free to add more languages, problem solutions, or improve existing examples!
