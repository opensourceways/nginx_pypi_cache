# 底座默认取西南区 SWR（集群内可达）；如需覆盖传 --build-arg NGINX_IMAGE=...
# 原上游 FROM nginx:1.23.2 是 docker.io，gy-006 buildkitd 到 docker.io 不通，
# 故 SWR 需预置 modelfoundry/nginx:1.23.2（多架构，由构建前置步骤镜像）。
ARG NGINX_IMAGE=swr.cn-southwest-2.myhuaweicloud.com/modelfoundry/nginx:1.23.2
FROM ${NGINX_IMAGE}

RUN mkdir -p /var/lib/nginx/pypi/ /var/log/nginx/ /var/run/
ADD nginx.conf /etc/nginx/nginx.conf
