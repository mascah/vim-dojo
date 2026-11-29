default:
    @just --list

# Build ./shed, which reads the lessons next to it.
build:
    go build -o shed .

# Link ~/.local/bin/shed to this checkout's build, as the everyday shed.
install: build
    mkdir -p ~/.local/bin
    ln -sf "{{justfile_directory()}}/shed" ~/.local/bin/shed

# The shell's Go tests and the runner's headless suite; WOODSHED_SECTION=foundations checks one section.
test:
    go test ./...
    vim -Nu NONE -i NONE -n -es -S test/woodshed.vim

# gofmt, vet, both suites, and real keys typed through tmux. _snippets/ is drill text, left unformatted.
check:
    @test -z "$(gofmt -l *.go)" || { gofmt -l *.go; echo "gofmt: files need formatting"; exit 1; }
    go vet ./...
    go test ./...
    vim -Nu NONE -i NONE -n -es -S test/woodshed.vim
    sh test/typing.sh
