# Inventory and connectivity · revision exercise

[Class 198](../README.md#class-198-understanding-inventory)

The [sample inventory](inventory.ini) demonstrates one local group and two placeholder web hosts. No external connection is needed to inspect the inventory or test the local connection. The web IP addresses are reserved for documentation, not real deployment targets.

From this directory, use an installed Ansible control environment.

```bash
ansible-inventory -i inventory.ini --graph
ansible-inventory -i inventory.ini --list
ansible local -i inventory.ini -m ansible.builtin.ping
```

Expected: the inventory shows `local` and `web` groups and the local module returns `pong` if Python and Ansible are working. No package installation or production change occurs. To practice SSH, create a separate inventory with authorized lab hosts, verify fingerprints, and run the ping module against one host first. Do not commit keys, credentials or private inventory details.

This is independent suggested practice; execution is not confirmed.
