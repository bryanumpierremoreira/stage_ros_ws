#!/bin/bash

# Permite que o Docker acesse o servidor X11 (para abrir a janela do Stage)    
xhost +local:docker

docker run --rm -it \
  --env DISPLAY=$DISPLAY \
  --env QT_X11_NO_MITSHM=1 \
  --volume /tmp/.X11-unix:/tmp/.X11-unix \
  -v "$(pwd)/backdoor:/backdoor" \
  --name stage_container \
  meu_stage_custom
