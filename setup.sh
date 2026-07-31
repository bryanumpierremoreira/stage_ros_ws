#!/bin/bash

# Cores para o terminal
GREEN='\033[0;32m'
NC='\033[0m' # Sem cor

echo -e "${GREEN}### Iniciando Setup do Workspace ROS 2 Stage ###${NC}"

# 1. Cria a estrutura de pastas se não existir
#echo "Criando diretórios..."
#mkdir -p src world/bitmaps launch docker

# 2. Clona os repositórios necessários dentro de src/
echo "Clonando pacotes..."
cd ros_ws/src/

if [ ! -d "Stage" ]; then
    git clone https://github.com/tuw-robotics/Stage.git
else
    echo "Repositório Stage já existe. Pulando..."
fi

if [ ! -d "stage_ros2" ]; then
    git clone https://github.com/tuw-robotics/stage_ros2.git
else
    echo "Repositório stage_ros2 já existe. Pulando..."
fi

# 2.5 Copiando arquivos
cd ../..
cp launch/stage.launch.py ros_ws/src/stage_ros2/launch/stage.launch.py
cp world/cave_world.world ros_ws/src/stage_ros2/world/cave_world.world
cp world/bitmaps/cave_world.png ros_ws/src/stage_ros2/world/bitmaps/cave_world.png


# 3. Build da Imagem Docker
echo -e "${GREEN}### Iniciando Build da Imagem Docker ###${NC}"
# Usamos o caminho relativo ao Dockerfile e o contexto atual (.)
#docker build -t meu_stage_custom -f docker/Dockerfile .
# 3. Build da Imagem Docker passando o seu usuário/UID/GID do hosts
docker build \
  --build-arg USERNAME=$USER \
  --build-arg USER_UID=$(id -u) \
  --build-arg USER_GID=$(id -g) \
  -t meu_stage_custom -f docker/Dockerfile .

echo -e "${GREEN}### Setup concluído! ###${NC}"
echo "Para rodar o simulador, use o comando de execução com suporte à interface gráfica."
