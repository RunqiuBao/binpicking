# install ur driver
apt install ros-${ROS_DISTRO}-ur-robot-driver ros-${ROS_DISTRO}-ur-calibration

# install catkin workspace tool
apt install python3-wstool

# install moveit for ur3e
apt-get install ros-$ROS_DISTRO-universal-robots

# install pybind11
apt install pybind11-dev

# install deps
rosdep update
rosdep install --from-paths src --ignore-src -y