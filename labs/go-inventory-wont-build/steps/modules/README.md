# Modules and packages

A Go **module** is a project: a folder with a `go.mod` naming the module's **path**, like `example.com/hello`. Every folder inside is a **package**, imported as `<module path>/<folder>`. A program starts in package `main`, function `main`.

    mkdir -p hello && cd hello
    go mod init example.com/hello
    # write main.go:
    #   package main
    #   import "fmt"
    #   func main() { fmt.Println("hello, inventory") }
    go run .
    go build -o hello-bin . && ./hello-bin

## Your task

Create the module `example.com/hello` in `hello/`, with a program that prints something.
