#!/bin/bash
set -euo pipefail

# Facts of web1.
ansible -i inventory.ini web1 -m ansible.builtin.setup \
  -a 'filter=ansible_memtotal_mb,ansible_distribution,ansible_hostname'
ansible-playbook facts.yml -i inventory.ini

# Three measurements for each playbook, in the same environment.
for attempt in 1 2 3; do
  echo "=== Run $attempt: with facts ==="
  time ansible-playbook with-facts.yml -i inventory.ini --limit web1
  echo "=== Run $attempt: without facts ==="
  time ansible-playbook without-facts.yml -i inventory.ini --limit web1
done

# Generate the file and read it over SSH.
ansible-playbook memory.yml -i inventory.ini
ssh -i /keys/id_ed25519 -o BatchMode=yes \
  -o StrictHostKeyChecking=accept-new \
  -o UserKnownHostsFile=/tmp/ansible-known-hosts \
  ansible@web1 'cat /home/ansible/pg-memory.conf'

# Repeat to verify idempotence (expected: changed=0).
ansible-playbook memory.yml -i inventory.ini
