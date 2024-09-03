# check=error=true

# python2 not available in 24.04
FROM ubuntu:20.04

ARG UNAME
ARG UID
ARG GID

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    # python2 \
    build-essential \
    libssl-dev \
    bc \
    # python-is-python2 \
    openssl \
    ccache \
    android-sdk-libsparse-utils \
    libcap2-bin
    # && rm -rf /var/lib/apt/lists/*

RUN if [ ${UID:-0} -ne 0 ] && [ ${GID:-0} -ne 0 ]; then \
    userdel -r `getent passwd ${UID} | cut -d : -f 1` > /dev/null 2>&1; \
    groupdel -f `getent group ${GID} | cut -d : -f 1` > /dev/null 2>&1; \
    groupadd -g ${GID} -o ${UNAME} && \
    useradd -u $UID -g $GID ${UNAME} \
;fi

RUN CCACHE_PATH=$(which ccache) && \
    ln -s $CCACHE_PATH /usr/local/bin/gcc && \
    ln -s $CCACHE_PATH /usr/local/bin/g++ && \
    ln -s $CCACHE_PATH /usr/local/bin/cc && \
    ln -s $CCACHE_PATH /usr/local/bin/c++ && \
    ln -s $CCACHE_PATH /usr/local/bin/clang

RUN apt-get install -y --no-install-recommends \
#     python3 \
#     python3-pkgconfig \
#     python3-pip \
#     python3-dev \
#     python3-setuptools \
#     python3-wheel \
#     libdbus-1-dev \
#     libglib2.0-dev \
    
#     pkg-config
    # python-is-python3

RUN apt-get install -y --no-install-recommends curl ca-certificates

# RUN pip3 install uv meson ninja

RUN curl -LsSf https://astral.sh/uv/install.sh | sh
ENV PATH="/root/.cargo/bin:$PATH"
RUN uv python install 3.12
# RUN uv pip install --system meson ninja

ENTRYPOINT ["tail", "-f", "/dev/null"]
