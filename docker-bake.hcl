group "default" {
  targets = ["one", "two", "three"]
}

target "one" {
  dockerfile = "images/one/Dockerfile"
}

target "two" {
  dockerfile = "images/two/Dockerfile"
  contexts   = { "ghcr.io/escarcelle/move-canary-one:dev" = "target:one" }
}

target "three" {
  dockerfile = "images/three/Dockerfile"
  contexts   = { "ghcr.io/escarcelle/move-canary-two:dev" = "target:two" }
}
