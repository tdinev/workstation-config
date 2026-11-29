set dotenv-load := true

default:
    just --list

build image:
    podman build \
      --build-arg FEDORA_VERSION={{FEDORA_VERSION}} \
      --build-arg IMAGE_VERSION={{IMAGE_VERSION}} \
      --file containers/{{image}}/Containerfile \
      --tag tdinev/fedora-{{image}}:{{IMAGE_VERSION}} \
      containers/{{image}}

general:
    just build general

java:
    just build java

node:
    just build node

openshift:
    just build openshift

all:
    just general
    just java
    just node
    just openshift

toolbox image:
    toolbox create \
      --image tdinev/fedora-{{image}}:{{IMAGE_VERSION}} \
      {{image}}

rebuild:
    toolbox rm -f general
    just general
    just toolbox general
