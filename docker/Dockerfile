# Usa a imagem base do ROS 2 Humble
FROM osrf/ros:humble-desktop

# Atualiza os pacotes
RUN apt-get update && apt-get install -y \
    curl \
    gnupg2 \
    lsb-release \
    build-essential \
    cmake \
    git \
    python3-pip \
    python3-colcon-common-extensions \
    python3-rosdep \
    python3-vcstool \
    ros-humble-ament-cmake

# Cria o workspace dentro do container
COPY ros_ws ros_ws
   
# 1. Copia a pasta src inteira (que já contém os clones que você fez no host)
#COPY src/ /ros2_ws/src/

# Cria a pasta do workspace
WORKDIR /ros_ws/src

# Inicializa o rosdep (ignora se já estiver inicializado no container base)
RUN rosdep init || true
RUN rosdep update


# Instala as dependências dos pacotes clonados
#RUN rosdep install --from-paths src --ignore-src -r -y
RUN rosdep install --from-paths ./Stage --ignore-src -r -y  # install dependencies for Stage
RUN rosdep install --from-paths ./stage_ros2 --ignore-src -r -y  # install dependencies for stage_ros2
# Compila os pacotes
#RUN colcon build --symlink-install

# Volta ao diretório raiz do workspace
WORKDIR /ros_ws

# 4. Compila tudo dentro do container
RUN /bin/bash -c "source /opt/ros/humble/setup.bash && \
    cd /ros_ws && \
    colcon build --symlink-install"

# Configura o bash para carregar o ambiente automaticamente ao abrir o container
RUN echo "source /opt/ros/humble/setup.bash" >> ~/.bashrc && \
    echo "source /ros2_ws/install/setup.bash" >> ~/.bashrc

