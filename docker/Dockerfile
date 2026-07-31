# Usa a imagem base do ROS 2 Humble
FROM osrf/ros:humble-desktop

# Declara os argumentos com valores padrão (fallbacks)
ARG USERNAME=rosuser
ARG USER_UID=1000
ARG USER_GID=$USER_UID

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
    ros-humble-ament-cmake \
    sudo \
    && rm -rf /var/lib/apt/lists/*

# Cria o grupo e o usuário casando o UID/GID do host, com permissão de sudo sem senha
RUN groupadd --gid $USER_GID $USERNAME \
    && useradd --uid $USER_UID --gid $USER_GID -m $USERNAME \
    && echo "$USERNAME ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/$USERNAME \
    && chmod 0440 /etc/sudoers.d/$USERNAME
    
# Cria o workspace dentro do container
#COPY ros_ws ros_ws
COPY --chown=$USER_UID:$USER_GID ros_ws /ros_ws

# Inicializa o rosdep (ignora se já estiver inicializado no container base)
RUN rosdep init || true

# 1. Copia a pasta src inteira (que já contém os clones que você fez no host)
#COPY src/ /ros2_ws/src/

# Cria a pasta do workspace
# Muda para o usuário não-root a partir daqui
USER $USERNAME
WORKDIR /ros_ws/src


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
#RUN echo "source /opt/ros/humble/setup.bash" >> ~/.bashrc && \
#    echo "source /ros_ws/install/setup.bash" >> ~/.bashrc

# Configura o .bashrc do usuário criado
RUN echo "source /opt/ros/humble/setup.bash" >> /home/$USERNAME/.bashrc && \
    echo "source /ros_ws/install/setup.bash" >> /home/$USERNAME/.bashrc

