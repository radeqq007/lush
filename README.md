# Lush

A simple task runner.

# Installation

```sh
go install github.com/radeqq007/lush@latest
```

## Example Usage

```lua
local output = "bin/lush"

task("build", function(target)
  target = target or output
  run("go", "build", "-o", target)
  print("Compiled.")
end)

task("format", function()
  run("go", "fmt", ".")
end)

task("release", function()
  run_task("format")
  run_task("build")
  print("Release ready: " .. output)
end)
```

```sh
lush release 
```
