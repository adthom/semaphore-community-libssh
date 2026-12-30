# Semaphore UI Community with libssh

An unofficial [Semaphore UI Community](https://github.com/semaphoreui/semaphore) server for Linux AMD64 and ARM64. It includes libssh, ansible-pylibssh and pexpect for `ansible.builtin.expect` and removes Paramiko. Playbooks that require Paramiko need a different runtime.

Use the [upstream Docker settings](https://semaphoreui.com/docs/admin-guide/installation/docker) with this image and select the transport in `ansible.cfg`.

```ini
[persistent_connection]
ssh_type = libssh
```

The [build workflow](https://github.com/adthom/semaphore-community-libssh/actions/workflows/build.yml) tests each architecture offline on a native runner. Both share one image reference, `ghcr.io/adthom/semaphore-community-libssh`. Choose the upstream version tag or the Git commit. Pin the index digest from the workflow summary for reproducible deployments.

Build locally with `docker build -t semaphore-community-libssh .`.

The [MIT license](LICENSE) covers the build files and Semaphore UI Community. The image license label also covers the added [Python binding](https://github.com/ansible/pylibssh/blob/v1.4.0/LICENSE.rst), [libssh](https://www.libssh.org/) and the ISC-licensed pexpect and ptyprocess packages. Other bundled packages retain their own licenses.
