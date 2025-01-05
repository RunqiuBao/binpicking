# for robotiq
pip install pymodbus==2.5.3

# for ur
rosdep update
rosdep install --rosdistro $ROS_DISTRO --ignore-src --from-paths src
# ros controllers
apt install ros-noetic-ros-controllers

# moveit
apt update && apt install ros-noetic-moveit

# socat
apt install socat