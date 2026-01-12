FROM ros:humble-ros-base-jammy

RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y \
    git \
    vim \
    wget \
    tmux \
    terminator \
    mesa-utils \
    ros-humble-ros-gz \
    && rm -rf /var/lib/apt/lists/*

ARG USERNAME=ros
ARG USER_UID=1000
ARG USER_GID=$USER_UID

# Create a non-root user
RUN groupadd --gid $USER_GID $USERNAME \
    && useradd -s /bin/bash --uid $USER_UID --gid $USER_GID -m $USERNAME \ 
    && mkdir /home/$USERNAME/.config && chown $USER_UID:$USER_GID /home/$USERNAME/.config
# Set up sudo
RUN apt-get update \
&& apt-get install -y sudo \
&& echo $USERNAME ALL=\(root\) NOPASSWD:ALL > /etc/sudoers.d/$USERNAME \
&& chmod 0440 /etc/sudoers.d/$USERNAME \
&& rm -rf /var/lib/apt/lists/*

# RUN usermod -aG video $USERNAME
# && usermod -aG render $USERNAME

RUN echo "source /opt/ros/jazzy/setup.bash" >> ~/.bashrc

CMD ["terminator"]