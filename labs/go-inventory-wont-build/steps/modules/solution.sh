set -e
cd "$LAB_DIR"
mkdir -p hello && cd hello
[ -f go.mod ] || go mod init example.com/hello >/dev/null 2>&1
printf 'package main\n\nimport "fmt"\n\nfunc main() {\n\tfmt.Println("hello, inventory")\n}\n' > main.go
