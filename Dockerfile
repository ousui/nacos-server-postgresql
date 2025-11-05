# Nacos Dockerfile
# FROM nacos/nacos-server:v3.1.0
FROM gz01-srdart.srdcloud.cn/public/public-docker-virtual/nacos/nacos-server:v3.1.0

ADD conf/application.properties ${BASE_DIR}/conf/application.properties
ADD plugins ${BASE_DIR}/plugins/ext

# append the extension dir to the loader path
ENV JAVA_OPT_EXT="-Dloader.path=${BASE_DIR}/plugins/ext"