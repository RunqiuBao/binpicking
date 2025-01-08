roslaunch ur_robot_driver ur3e_bringup.launch robot_ip:=192.168.0.179 reverse_ip:=192.168.0.180 kinematics_config:="${HOME}/my_robot_calibration.yaml"

# launch planning
# roslaunch ur3e_moveit_config moveit_planning_execution.launch

# launch rviz interface
# roslaunch ur3e_moveit_config moveit_rviz.launch rviz_config:=$(rospack find ur3e_moveit_config)/launch/moveit.rviz
