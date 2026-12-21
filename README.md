# Semaphore UI with libssh

A Linux amd64 build of [Semaphore UI Community](https://github.com/semaphoreui/semaphore) for Ansible network jobs. It installs libssh and ansible-pylibssh at build time and removes Paramiko. Playbooks that require Paramiko will need a different runtime.

Build locally with `docker build --platform linux/amd64 -t semaphore-libssh .`. Use the [upstream Docker settings](https://semaphoreui.com/docs/admin-guide/installation/docker) and select the transport in `ansible.cfg`.

```ini
[persistent_connection]
ssh_type = libssh
```

The [build workflow](https://github.com/adthom/semaphore-libssh/actions/workflows/build.yml) tests the runtime without network access. On main it publishes `ghcr.io/adthom/semaphore-server-libssh` tagged with the Git commit. Use the digest from the workflow summary for deployment.

The [MIT license](LICENSE) covers the build files and Semaphore UI Community. Bundled dependencies retain their own licenses.
