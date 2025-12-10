cmake_minimum_required(VERSION 2.8.3)
project(scout_base)

add_compile_options(-std=c++11)

# 不依赖catkin自动find_package，直接手动指定依赖
find_package(catkin REQUIRED COMPONENTS    
    roslaunch 
    roscpp 
    sensor_msgs
    std_msgs
    geometry_msgs
    tf2 
    tf2_ros
    scout_msgs
)

catkin_package(
  INCLUDE_DIRS include
  LIBRARIES scout_messenger
  CATKIN_DEPENDS scout_msgs roscpp
)

###########
## Build ##
###########
# 手动添加ugv_sdk头文件路径（绝对路径）
include_directories(
    include
    ${catkin_INCLUDE_DIRS}
    /home/amov/amovcar_old/src/ugv_sdk/include  # ugv_sdk头文件路径
)

# 手动添加ugv_sdk库目录（可选，主要靠绝对路径库文件）
link_directories(
    ${catkin_LIBRARY_DIRS}
    /home/amov/amovcar_old/build/ugv_sdk  # 修正：ugv_sdk库目录（build下）
)

# 关键修正：用实际查到的绝对路径指向libugv_sdk.so
set(UGV_SDK_LIB /home/amov/amovcar_old/build/ugv_sdk/libugv_sdk.so)

## 编译scout_messenger库
add_library(scout_messenger STATIC src/scout_messenger.cpp)
target_link_libraries(scout_messenger 
    ${catkin_LIBRARIES}
    ${UGV_SDK_LIB}  # 绝对路径链接ugv_sdk库
)
add_dependencies(scout_messenger ${${PROJECT_NAME}_EXPORTED_TARGETS} ${catkin_EXPORTED_TARGETS})

## 编译核心驱动节点
add_executable(scout_base_node src/scout_base_node.cpp)
target_link_libraries(scout_base_node 
    scout_messenger 
    ${catkin_LIBRARIES}
    ${UGV_SDK_LIB}
)

## 编译speed节点
add_executable(speed src/speed.cpp)
target_link_libraries(speed 
    ${catkin_LIBRARIES}
    ${UGV_SDK_LIB}
)

#############
## Install ##
#############
install(TARGETS scout_messenger scout_base_node speed
  RUNTIME DESTINATION ${CATKIN_PACKAGE_BIN_DESTINATION}
  LIBRARY DESTINATION ${CATKIN_PACKAGE_LIB_DESTINATION}
  ARCHIVE DESTINATION ${CATKIN_PACKAGE_LIB_DESTINATION}
)

install(DIRECTORY include/${PROJECT_NAME}/
  DESTINATION ${CATKIN_PACKAGE_INCLUDE_DESTINATION}
)

install(DIRECTORY launch
  DESTINATION ${CATKIN_PACKAGE_SHARE_DESTINATION}
)

