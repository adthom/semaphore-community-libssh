FROM semaphoreui/semaphore-community:v2.20.24@sha256:4bed5b01aaa1e8bacf6b01e963a8ef1f3d674109c838e000f15369588fbc3fc9

ARG SOURCE=https://github.com/adthom/semaphore-community-libssh
LABEL maintainer="adthom" \
      org.opencontainers.image.source="$SOURCE" \
      org.opencontainers.image.url="$SOURCE" \
      org.opencontainers.image.vendor="adthom" \
      org.opencontainers.image.title="Semaphore UI Community with libssh" \
      org.opencontainers.image.description="Semaphore UI Community with ansible-pylibssh and pexpect for Ansible network automation. Paramiko is removed." \
      org.opencontainers.image.licenses="MIT AND LGPL-2.1-or-later AND BSD-2-Clause AND ISC"

# PyPI has no Alpine wheel. Keep the compiler and headers out of the runtime.
USER root
RUN --mount=type=bind,source=requirements.txt,target=/tmp/requirements.txt \
    apk add --no-cache libssh && \
    apk add --no-cache --virtual .build-deps gcc musl-dev python3-dev libssh-dev && \
    pip install --no-cache-dir -r /tmp/requirements.txt && \
    apk del .build-deps
COPY LICENSE /usr/share/licenses/semaphore-community-libssh/LICENSE

USER 1001
RUN pip uninstall -y paramiko && pip check && \
    python -c 'from pylibsshext import session, scp, sftp'
