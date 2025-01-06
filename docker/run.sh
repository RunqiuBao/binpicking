# allow GUI application in docker container to reach host device.
# note GUI might still fail, try launching a few more times.
xhost +local:docker

docker run -it \
    --env="DISPLAY=$DISPLAY" \
    --env="QT_X11_NO_MITSHM=1" \
    --volume="/tmp/.X11-unix:/tmp/.X11-unix:rw" \
    --volume="/home/runqiu/code/binpicking/src:/root/catkin_ws/src:rw" \
    --volume="/home/runqiu/datasets:/root/data:rw" \
    --volume="/usr/local:/usr/local" \
    --gpus all \
    -p 192.168.0.180:50001-50003:50001-50003 \
    --name=env_ur3eonly \
    env_rosnoetic_cuda126_ur3e \
    bash
echo "done"

