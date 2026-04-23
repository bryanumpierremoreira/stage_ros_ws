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
Acessa o diretório principal:
```bash
cd stage_ros_ws
```
### 2. Rodar o script de Setup
O script `setup.sh` irá criar a estrutura de pastas necessária, clonar os repositórios oficiais do Stage e construir a imagem Docker com as modificações de mapa.

```bash
chmod +x setup.sh
```

```bash
./setup.sh
```

### 3. Executando o Simulador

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

Para criar seus nós faça isso diretamente no container no diretório `ros_ws/src`. Para isso, é necessário acessar a pasta `src`:

```bash
# Entrando na pasta de código
cd src/
```

Dentro da pasta `src` crie o seu pacote C++ ou Python conforme as aulas anteriores de ROS2. Exemplo:

```bash
# Criando um pacote Python de exemplo
ros2 pkg create --build-type ament_python MEU_PACOTE_CONTROLE --dependencies rclpy geometry_msgs
```
Após criar o pacote, o mesmo será encontrado na pasta local `ros_ws/src` do seu diretório. Dessa forma, pode abrir o arquivo `.cpp` no seu editor de texto vscode, por exemplo.

Depois de criar e alterar os scripts do controlador é necessário dizer ao ROS2 que essas alterações existem, portanto, devemos contruir o pacote e atualizar as variáveis de ambiente novamente. Primeiro, mudamos o diretório para o `ros_ws` no container:

```bash
cd /ros_ws
```
Esse comando constroí o seu pacote. 
```bash
colcon build
```

Depois, é só copiar o comando abaixo e colar no terminal para o ambiente ser atualizado.

```bash
source /opt/ros/humble/setup.bash && source install/setup.bash
```

### Rodando o controlador 

Rode o arquivo `control_terminal.sh` que se encontra no repositório local da mesma forma como rodou o `run.sh` no seu computador na [Seção 3](#3-executando-o-simulador).

Abra um terminal e cole:

```bash
# Permite execução do arquivo e executa em sequencia
chmod +x control_terminal.sh && ./control_terminal.sh
```

Após entrar no container usando o script `./control.sh`, você terá um terminal pronto para comandos. O comando padrão para rodar os nós é:
```bash
ros2 run <nome_do_pacote> <nome_do_executavel>
```

#### Exemplo Prático
Se você criou um pacote chamado `meu_pacote_controle` com um nó chamado `teleop_node`, o comando seria:
```bash
ros2 run meu_pacote_controle teleop_node
```

#### O que pode dar errado (e como resolver)
Se ao digitar o comando você receber o erro `Package not found`, verifique os seguintes pontos:


##### 1. O ambiente foi carregado? (source)
O ROS 2 só encontra pacotes que estão no "caminho" do terminal atual. Dentro do container, o seu workspace deve ser carregado com:

```bash
source /ros_ws/install/setup.bash
```

##### 2. O Pacote foi compilado?
Se você acabou de criar o pacote ou de adicionar um arquivo novo, o ROS 2 não vai encontrá-lo até que ele seja compilado. Você deve rodar o build (na raiz /ros_ws):

```bash
# voce deve estar em /ros_ws/
colcon build --packages-select meu_pacote_controle
```
e
```bash
# voce deve estar em /ros_ws/
source install/setup.bash
```

##### 3. Verificando os pacotes instalados
Para ter certeza de que o seu pacote está visível para o sistema, você pode listar todos os pacotes que o ROS 2 consegue enxergar no momento:

```bash
ros2 pkg list | grep meu_pacote
```

### Dúvidas

Em caso de dúvidas, contate bryanumpierremoreira@gmail.com