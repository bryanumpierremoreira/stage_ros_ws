# ROS 2 Stage Simulator Workspace

Este repositório contém um ambiente configurado para o simulador Stage no ROS 2 Humble, utilizando Docker para garantir que todas as dependências funcionem corretamente em qualquer máquina.

Caso queiram utilizar o ros2 diretamente na máquina de vocês utilizem esse [readme](install_stage.md).

## Pré-requisitos
antes de começar, certifique-se de ter instalado em sua máquina:
- Docker
- Git

## How To

### 1. Clone este repositório

Primeiro, baixe este projeto para sua máquina local:

```bash
git clone https://github.com/bryanumpierremoreira/stage_ros_ws.git
```
### 2. Rodar o script de Setup
O script `setup.sh` irá criar a estrutura de pastas necessária, clonar os repositórios oficiais do Stage e construir a imagem Docker com as modificações de mapa.

```bash
chmod +x setup.sh
```

```bash
./setup.sh
```

### Executando o Simulador

Para rodar o container com suporte à interface gráfica (GUI), utilize o comando abaixo. Ele configura a permissão do servidor X11 para que a janela do Stage apareça na sua tela.
```bash
chmod +x run.sh
```

```bash
./run.sh
```

### Estrutura da imagem 
Ao rodar o script `run.sh` a imagem direciona o usuário para a pasta `/ros_ws/`. Para utilizar o simulador cole os comandos abaixo:

```bash
# Você deve estar em /ros_ws/
colcon build
```
e
```bash
# Você deve estar em /ros_ws/
source install/setup.bash
```

Então:
```shell
ros2 launch stage_ros2 stage.launch.py world:=cave_world enforce_prefixes:=false one_tf_tree:=true
```

### Desenvolvimento

Para criar seus nós faça isso no diretório `ros_ws/src`:

```bash
# Entrando na pasta de código
cd src/
```

```bash
# Criando um pacote Python de exemplo
ros2 pkg create --build-type ament_python MEU_PACOTE_CONTROLE --dependencies rclpy geometry_msgs
```

Mudando diretório para o ros_ws:

```bash
cd /ros_ws
```

Carregando o ambiente novamente:
```bash
source /opt/ros/humble/setup.bash
```

Carregando o ambiente do workspace novamente:
```bash
source install/setup.bash
```
