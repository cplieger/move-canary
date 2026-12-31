group "default" {
  targets = ["one", "two", "three"]
}

target "both" {
  platforms = ["linux/amd64", "linux/arm64"]
}

target "one" {
  inherits   = ["both"]
  dockerfile = "images/one/Dockerfile"
}

target "two" {
  inherits   = ["both"]
  dockerfile = "images/two/Dockerfile"
  contexts   = { "ghcr.io/escarcelle/move-canary-one:dev" = "target:one" }
}

target "three" {
  inherits   = ["both"]
  dockerfile = "images/three/Dockerfile"
  contexts   = { "ghcr.io/escarcelle/move-canary-two:dev" = "target:two" }
}
