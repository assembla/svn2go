FROM debian:trixie

ARG GO_VERSION=1.27.5
ARG SVN_VERSION=subversion-1.14.5

VOLUME /app

RUN apt-get update && apt-get -y --fix-missing install git wget curl cmake make gcc g++ liblz4-1 pkg-config liblz4-dev \
    libutf8proc3 libutf8proc-dev libserf-1-1 libserf-dev libsqlite3-dev zlib1g zlib1g-dev

RUN cd /usr/src && \
    curl https://dlcdn.apache.org/subversion/${SVN_VERSION}.tar.gz --output ${SVN_VERSION}.tar.gz --silent && \
    tar xvf ${SVN_VERSION}.tar.gz && cd ${SVN_VERSION} && \
    ./configure --without-berkeley-db && make -j4 && make install && ldconfig && \
    cd /usr/src && wget https://dl.google.com/go/go${GO_VERSION}.linux-amd64.tar.gz -q -O go.tar.gz && \
    tar xzf go.tar.gz -C /usr/local && ln -sf /usr/local/go/bin/go /usr/local/bin/

WORKDIR /app

CMD ["/bin/bash"]
