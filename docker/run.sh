# allow GUI application in docker container to reach host device.
# note GUI might still fail, try launching a few more times.
xhost +local:docker

docker run -it \
    --privileged \
    --volume="/dev:/dev" \
    --env="DISPLAY=$DISPLAY" \
    --env="QT_X11_NO_MITSHM=1" \
    --volume="/usr/bin/metavision_viewer:/usr/bin/metavision_viewer:rw" \
    --volume="/usr/bin/silkyevcam_mask_pixel_util:/usr/bin/silkyevcam_mask_pixel_util:rw" \
    --volume="/usr/bin/silkyevcam_platform_info:/usr/bin/silkyevcam_platform_info:rw" \
    --volume="/usr/share/metavision:/usr/share/metavision:rw" \
    --volume="/usr/lib/metavision:/usr/lib/metavision:rw" \
    --volume="/usr/lib/libmetavision_hal_discovery.so:/usr/lib/libmetavision_hal_discovery.so:ro" \
    --volume="/usr/lib/libmetavision_hal_discovery.so.4:/usr/lib/libmetavision_hal_discovery.so.4:ro" \
    --volume="/usr/lib/libmetavision_hal_discovery.so.4.6.1:/usr/lib/libmetavision_hal_discovery.so.4.6.1:ro" \
    --volume="/usr/lib/libmetavision_hal.so:/usr/lib/libmetavision_hal.so:ro" \
    --volume="/usr/lib/libmetavision_hal.so.4:/usr/lib/libmetavision_hal.so.4:ro" \
    --volume="/usr/lib/libmetavision_hal.so.4.6.1:/usr/lib/libmetavision_hal.so.4.6.1:ro" \
    --volume="/usr/lib/libmetavision_sdk_analytics.so:/usr/lib/libmetavision_sdk_analytics.so:ro" \
    --volume="/usr/lib/libmetavision_sdk_analytics.so.4:/usr/lib/libmetavision_sdk_analytics.so.4:ro" \
    --volume="/usr/lib/libmetavision_sdk_analytics.so.4.6.1:/usr/lib/libmetavision_sdk_analytics.so.4.6.1:ro" \
    --volume="/usr/lib/libmetavision_sdk_base.so:/usr/lib/libmetavision_sdk_base.so:ro" \
    --volume="/usr/lib/libmetavision_sdk_base.so.4:/usr/lib/libmetavision_sdk_base.so.4:ro" \
    --volume="/usr/lib/libmetavision_sdk_base.so.4.6.1:/usr/lib/libmetavision_sdk_base.so.4.6.1:ro" \
    --volume="/usr/lib/libmetavision_sdk_calibration.so:/usr/lib/libmetavision_sdk_calibration.so:ro" \
    --volume="/usr/lib/libmetavision_sdk_calibration.so.4:/usr/lib/libmetavision_sdk_calibration.so.4:ro" \
    --volume="/usr/lib/libmetavision_sdk_calibration.so.4.6.1:/usr/lib/libmetavision_sdk_calibration.so.4.6.1:ro" \
    --volume="/usr/lib/libmetavision_sdk_core.so:/usr/lib/libmetavision_sdk_core.so:ro" \
    --volume="/usr/lib/libmetavision_sdk_core.so.4:/usr/lib/libmetavision_sdk_core.so.4:ro" \
    --volume="/usr/lib/libmetavision_sdk_core.so.4.6.1:/usr/lib/libmetavision_sdk_core.so.4.6.1:ro" \
    --volume="/usr/lib/libmetavision_sdk_cv.so:/usr/lib/libmetavision_sdk_cv.so:ro" \
    --volume="/usr/lib/libmetavision_sdk_cv.so.4:/usr/lib/libmetavision_sdk_cv.so.4:ro" \
    --volume="/usr/lib/libmetavision_sdk_cv.so.4.6.1:/usr/lib/libmetavision_sdk_cv.so.4.6.1:ro" \
    --volume="/usr/lib/libmetavision_sdk_cv3d.so:/usr/lib/libmetavision_sdk_cv3d.so:ro" \
    --volume="/usr/lib/libmetavision_sdk_cv3d.so.4:/usr/lib/libmetavision_sdk_cv3d.so.4:ro" \
    --volume="/usr/lib/libmetavision_sdk_cv3d.so.4.6.1:/usr/lib/libmetavision_sdk_cv3d.so.4.6.1:ro" \
    --volume="/usr/lib/libmetavision_sdk_driver.so:/usr/lib/libmetavision_sdk_driver.so:ro" \
    --volume="/usr/lib/libmetavision_sdk_driver.so.4:/usr/lib/libmetavision_sdk_driver.so.4:ro" \
    --volume="/usr/lib/libmetavision_sdk_driver.so.4.6.1:/usr/lib/libmetavision_sdk_driver.so.4.6.1:ro" \
    --volume="/usr/lib/libmetavision_sdk_ui.so:/usr/lib/libmetavision_sdk_ui.so:ro" \
    --volume="/usr/lib/libmetavision_sdk_ui.so.4:/usr/lib/libmetavision_sdk_ui.so.4:ro" \
    --volume="/usr/lib/libmetavision_sdk_ui.so.4.6.1:/usr/lib/libmetavision_sdk_ui.so.4.6.1:ro" \
    --volume="/usr/lib/libhdf5_ecf_codec.so.1.0.1:/usr/lib/libhdf5_ecf_codec.so.1.0.1:ro" \
    --volume="/usr/bin/metavision_platform_info:/usr/bin/metavision_platform_info:ro" \
    --volume="/usr/share/cmake/MetavisionSDK:/usr/share/cmake/MetavisionSDK:ro" \
    --volume="/usr/include/metavision:/usr/include/metavision:ro" \
    --volume="/usr/share/cmake/MetavisionHAL:/usr/share/cmake/MetavisionHAL:ro" \
    --volume="/usr/share/cmake/hdf5_ecf:/usr/share/cmake/hdf5_ecf:ro" \
    --volume="/etc/udev/rules.d:/etc/udev/rules.d:ro" \
    --volume="/usr/lib/CenturyArks:/usr/lib/CenturyArks:rw" \
    --volume="/sys:/sys:ro" \
    --volume="/run/udev:/run/udev:ro" \
    --volume="/tmp/.X11-unix:/tmp/.X11-unix:rw" \
    --volume="/home/runqiu/code/binpicking/src:/root/catkin_ws/src:rw" \
    --volume="/home/runqiu/code/binpicking/lib:/root/lib:rw" \
    --volume="/home/runqiu/datasets:/root/data:rw" \
    --volume="/home/runqiu/code/binpicking/src/moveit_detector_node/resources:/root/installers:rw" \
    --gpus all \
    --net=host \
    -p 192.168.0.180:50001-50003:50001-50003 \
    --name=env_ur3emoveit \
    env_rosnoetic_cuda126_ur3emoveit \
    bash
echo "done"

