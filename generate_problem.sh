#!/usr/bin/env bash

# Usage: ./generate_problem.sh <slug> "Problem Title"

set -e
if [ -z "$1" ]; then
  echo "Usage: $0 <slug> \"Problem Title\""
  exit 1
fi

SLUG=$1
TITLE="$2"
BASE=Problems/$SLUG

mkdir -p "$BASE"

cat > "$BASE/README.md" <<EOF
# $TITLE

Problem: $TITLE

## Notes

Add your notes here.

## Languages

* C: $BASE/C_${SLUG}.c
* C++: $BASE/Cpp_${SLUG}.cpp
* Java: $BASE/Java_${SLUG}.java
* Python: $BASE/${SLUG}.py
* JavaScript: $BASE/${SLUG}.js
* Dart: $BASE/${SLUG}.dart
* Go: $BASE/${SLUG}.go
* Ruby: $BASE/${SLUG}.rb
* Rust: $BASE/${SLUG}.rs
* Kotlin: $BASE/${SLUG}.kt
* Swift: $BASE/${SLUG}.swift
* SQL: $BASE/${SLUG}.sql
EOF

# Create templates for each language
for lang in C Cpp Java Python JavaScript Dart Go Ruby Rust Kotlin Swift SQL; do
  case $lang in
    C) 
      f="$BASE/C_${SLUG}.c"
      echo '#include <stdio.h>

void solve(){
    // TODO
}

int main(){
    solve();
    return 0;
}' > "$f" 
      ;;
    Cpp) 
      f="$BASE/Cpp_${SLUG}.cpp"
      echo '#include <bits/stdc++.h>
using namespace std;

int main(){
    // TODO
    return 0;
}' > "$f" 
      ;;
    Java) 
      f="$BASE/Java_${SLUG}.java"
      echo 'public class Solution {
    public static void solve(){
        // TODO
    }

    public static void main(String[] args){
        solve();
    }
}' > "$f" 
      ;;
    Python) 
      f="$BASE/${SLUG}.py"
      echo 'def solve():
    # TODO
    pass

if __name__ == "__main__":
    solve()' > "$f" 
      ;;
    JavaScript) 
      f="$BASE/${SLUG}.js"
      echo 'function solve(){
    // TODO
}

solve();' > "$f" 
      ;;
    Dart) 
      f="$BASE/${SLUG}.dart"
      echo 'void main(){
    // TODO
}' > "$f" 
      ;;
    Go) 
      f="$BASE/${SLUG}.go"
      echo 'package main

import "fmt"

func main(){
    // TODO
    fmt.Println("Implement solution")
}' > "$f" 
      ;;
    Ruby) 
      f="$BASE/${SLUG}.rb"
      echo 'def solve
  # TODO
end

solve' > "$f" 
      ;;
    Rust) 
      f="$BASE/${SLUG}.rs"
      echo 'fn main(){
    // TODO
}' > "$f" 
      ;;
    Kotlin) 
      f="$BASE/${SLUG}.kt"
      echo 'fun solve(){
    // TODO
}

fun main(){
    solve()
}' > "$f" 
      ;;
    Swift) 
      f="$BASE/${SLUG}.swift"
      echo 'import Foundation

func solve(){
    // TODO
}

solve()' > "$f" 
      ;;
    SQL) 
      f="$BASE/${SLUG}.sql"
      echo '-- SQL solution/schema for '"$TITLE"'
-- TODO
SELECT 1;' > "$f" 
      ;;
  esac
done

echo "Scaffolded problem $SLUG in Problems/$SLUG"
