local output = "bin/lush"

task("build", function(target)
  target = target or output
  run("go", "build", "-o", target)
  print("Compiled.")
end)

task("format", function()
  run("go", "fmt", ".")
end)

task("cleanup", function()
  run("rm", "-rf", "bin")
end)
