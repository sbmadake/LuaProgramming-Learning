package = "mylib"
version = "1.0-1"
source = {
  url = "git+https://github.com/<you>/mylib.git",
  tag = "v1.0",
}
description = {
  summary = "A tiny example library",
  detailed = "Shows what a rockspec looks like.",
  homepage = "https://github.com/<you>/mylib",
  license = "MIT",
}
dependencies = {
  "lua >= 5.3",
}
build = {
  type = "builtin",
  modules = {
    mylib = "src/mylib.lua",
    ["mylib.utils"] = "src/mylib/utils.lua",
  },
}
