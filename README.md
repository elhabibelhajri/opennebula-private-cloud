# Private cloud with OpenNebula: high availability, monitoring, firewalls and autoscaling

A small private cloud built with **OpenNebula 7.4** (KVM) as an academic project at **ISIMA Mahdia**.
The control plane runs on **three front-ends in a Raft cluster** with a floating IP and shared NFS storage,
and was then extended with **monitoring and alerts**, **host firewalls**, **OneFlow autoscaling** and a full **reboot test**.

**Authors:** El Habib El Hajri and Altaf Brikat

> Educational lab: everything runs nested on one Windows PC with VirtualBox (four VMs, private addresses).
> It is not a production design, and the [known issues](#known-issues-and-roadmap) are listed openly.

![Architecture overview](docs/images/architecture-overview.jpg)

*Overview. The Leader and Follower labels are an example: the leader changes during the failover tests.*

<details>
<summary>Detailed architecture (ports and services)</summary>

![Detailed architecture](docs/screenshots/06-high-availability/01-architecture-after-the-highavailability-phase-three.jpg)

</details>

## What is in the lab

| Machine | Address | Role |
|---|---|---|
| one1 | 192.168.56.11 | Front-end (Raft server-0) and the only KVM hypervisor |
| one2 | 192.168.56.12 | Front-end (Raft server-1) |
| one3 | 192.168.56.13 | Front-end (Raft server-2), Prometheus, Grafana, OneFlow |
| nfs1 | 192.168.56.20 | NFS shared storage |
| floating IP | 192.168.56.10 | Always points to the current Raft leader (HTTPS) |

## What was built

- **OpenNebula 7.4** with KVM, Alpine Linux virtual machines, and a private VM network with NAT.
- **Security groups** (`sg-web`, `sg-ssh-seul`, `sg-isolee`) enforced as iptables rules, tested with port scans from inside a VM.
- **Users, groups, sharing rights and quotas** (alice, bob, group `etudiants`).
- **HTTPS** for the web interface with Nginx as a reverse proxy (TLS 1.3, self-signed certificate).
- **High availability:** three front-ends in a **Raft** cluster, one floating IP, NFS shared storage, daily database backup with a tested restore.
- **Monitoring:** node_exporter on all servers, **Prometheus** and **Grafana**, and a "Server down" alert.
- **Host firewalls** (ufw) on all four servers, applied one at a time with a snapshot, an open second SSH session and an automatic fallback timer.
- **Autoscaling** with **OneFlow**: scale-out triggered by CPU above 60 (see known issues).
- **Full reboot test** and a live validation session of the finished lab.

## Selected results

| Test | Result |
|---|---|
| Loss of the Raft leader | A new leader is elected, the floating IP moves, the web interface stays reachable. Ping to the floating IP: 356 sent, 355 received. |
| Shared state | After a failure, the returning server catches up and shows the same index and commit as the others. |
| Backup restore | Row counts of the restored database equal the live one (4/4, 4/4, 5/5, 2/2). |
| Alert | Stopping the exporter of one server turns the alert Firing in about 40 s; restarting it returns to Normal. |
| Firewall | NFS port 2049 blocked from outside, SSH still open, cluster index unchanged after each firewall. |
| VM network with firewall on | From inside a VM: gateway and internet reachable (0% loss) through the host NAT. |
| Full reboot | The four servers restart; cluster, firewalls and monitoring come back without manual repair. |

| | |
|---|---|
| ![Raft cluster](docs/screenshots/11-live-validation/01-v1.jpg) | ![New leader after failover](docs/screenshots/11-live-validation/11-v8.jpg) |
| ![Failover ping](docs/screenshots/11-live-validation/13-v8.jpg) | ![Alert firing](docs/screenshots/07-monitoring/04-the-exporter-of-nfs1-is-stopped.jpg) |
| ![Firewall proof](docs/screenshots/08-firewalls/02-from-the-windows-pc.jpg) | ![VM through NAT](docs/screenshots/11-live-validation/04-v3.jpg) |

## Repository layout

```
docs/                    Final report (PDF), overview diagram, and docs/screenshots/ with all 71 screenshots by section
configs/prometheus/      prometheus.yml (four nodes)
configs/grafana/         the "Server down" alert rule, step by step
configs/oneflow/         autoscaling service template (scale up at CPU > 60, down at CPU < 20)
scripts/monitoring/      node_exporter installation
scripts/firewall/        one ufw script per server, with a fallback timer
scripts/network/         NAT rule of the VM network (one1)
scripts/ha/              Raft cluster check
```

## How to use the scripts

Each script says in its first lines on which machine to run it. Read it first: the firewall scripts change the network rules.

```bash
# on every server
bash scripts/monitoring/install-node-exporter.sh

# on one3: copy configs/prometheus/prometheus.yml to /etc/prometheus/ and restart prometheus

# on each server, one at a time, with a snapshot and a second SSH session open
bash scripts/firewall/ufw-nfs1.sh        # then one3, one2, and one1 last
# after testing, cancel the fallback timer:
sudo systemctl stop ufw-fallback.timer

# on any front-end
bash scripts/ha/check-cluster.sh
```

The full procedure, with every test, is in [`docs/OpenNebula_Final_Report.pdf`](docs/OpenNebula_Final_Report.pdf). All screenshots, grouped by section and indexed, are in [`docs/screenshots`](docs/screenshots/README.md).

## Known issues and roadmap

These came out of the final validation and are documented in section 2.11 of the report.

- **The NAT rule of the VM network is not persistent.** It was lost after a reboot and had to be added again (`scripts/network/nat-masquerade.sh`). Next step: load it at boot.
- **OneFlow follows the Raft leader.** The Raft hook starts it only on the leader, and it is enabled on one3 only. Next step: enable it on all three front-ends with the same credentials file.
- **OneGate** listens on the VM bridge address, which exists only on one1, so it fails on the other servers.
- **Autoscaling** was shown scaling out, but the second VM stayed pending: the four powered-off VMs reserve 400 of the 500 CPU units. A full scale-up and scale-down cycle is still to be shown.
- Single hypervisor and single NFS server: the control plane is redundant, the virtual machines are not.
- Planned: second KVM node with live migration, Ansible automation, off-site backups, e-mail alerts.

## Lessons learned

- **Anything configured live must be made persistent and tested after a reboot.** The two items that did not survive a restart (the NAT rule and OneFlow) were exactly the ones set up by hand.
- A Raft cluster needs a **majority**: three servers survive one failure, two servers survive none.
- Test security groups from **inside another VM**, not from the host.
- Apply firewalls with a **safety net**: snapshot, second SSH session, SSH rule first, automatic fallback timer.

## License

Scripts and configuration files: MIT (see `LICENSE`). The report and screenshots in `docs/` are shared for reading; please credit the authors.
