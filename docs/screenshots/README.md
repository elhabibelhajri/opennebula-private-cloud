# Screenshots

All screenshots of the project, grouped by phase. Each caption says what the screenshot shows.

## Installation and first virtual machines

![Sunstone, the OpenNebula web interface, reachable on port 80 under /fireedge/sun](01-installation/01-sunstone-the-opennebula-web-interface-reachable.jpg)

*Sunstone, the OpenNebula web interface, reachable on port 80 under /fireedge/sunstone. The password field is masked.*

![Two virtual machines in the Running state, each with its own address on the priv](01-installation/02-two-virtual-machines-in-the-running.jpg)

*Two virtual machines in the Running state, each with its own address on the private network (alphine-01 with 256 MB, alpine-perso with 512 MB).*

## Security groups

![The three security group definitions are written and created (IDs 100, 101 and 1](02-security-groups/01-the-three-security-group-definitions-are.jpg)

*The three security group definitions are written and created (IDs 100, 101 and 102).*

![T3 and T4: with sg-web, port 22 is open, ports 80 and 443 are closed, and port 3](02-security-groups/02-t3-and-t4.jpg)

*T3 and T4: with sg-web, port 22 is open, ports 80 and 443 are closed, and port 3306 is filtered.*

![T5: from another VM, all four ports of the isolated machine (sg-isolee) are filt](02-security-groups/03-t5.jpg)

*T5: from another VM, all four ports of the isolated machine (sg-isolee) are filtered.*

![Inside the isolated VM: ping to another machine gives 100% packet loss, and the ](02-security-groups/04-inside-the-isolated-vm.jpg)

*Inside the isolated VM: ping to another machine gives 100% packet loss, and the iptables chains created by OpenNebula are visible.*

## Users, groups, rights and quotas

![Group quota for etudiants: 0 of 5 VMs, 4 GB of memory and 4 CPU.](03-users-and-quotas/01-group-quota-for-etudiants-0-of.jpg)

*Group quota for etudiants: 0 of 5 VMs, 4 GB of memory and 4 CPU.*

![Template permissions: the group may Use the template but cannot Manage or Admin ](03-users-and-quotas/02-template-permissions.jpg)

*Template permissions: the group may Use the template but cannot Manage or Admin it.*

![T6: alice tries to create a third virtual machine and is refused: "limit of 2 re](03-users-and-quotas/03-t6.jpg)

*T6: alice tries to create a third virtual machine and is refused: "limit of 2 reached for vms quota".*

![Administrator view: alice has used 2 of 2 VMs.](03-users-and-quotas/04-administrator-view.jpg)

*Administrator view: alice has used 2 of 2 VMs.*

![T7: logged in as bob, the VM list is empty, although two VMs of alice exist in t](03-users-and-quotas/05-t7.jpg)

*T7: logged in as bob, the VM list is empty, although two VMs of alice exist in the same group.*

## HTTPS with Nginx

![T8: HTTP 302 through Nginx, certificate subject, protocol TLSv1.3 and its cipher](04-https/01-t8.jpg)

*T8: HTTP 302 through Nginx, certificate subject, protocol TLSv1.3 and its cipher (AES-256-GCM).*

![Sunstone over HTTPS. The struck-through "https" is expected: the certificate is ](04-https/02-sunstone-over-https-the-struckthrough-https.jpg)

*Sunstone over HTTPS. The struck-through "https" is expected: the certificate is self-signed, so the browser does not trust it.*

![T9: the VNC console of a virtual machine works over HTTPS ("Connected") and show](04-https/03-t9.jpg)

*T9: the VNC console of a virtual machine works over HTTPS ("Connected") and shows a root shell.*

## Validation tests T1 to T10

![T1: the KVM host is "on" with 4 VMs, 400 of 500 CPU units (80%) and 1.3 GB of 10](05-validation-tests/01-t1.jpg)

*T1: the KVM host is "on" with 4 VMs, 400 of 500 CPU units (80%) and 1.3 GB of 10.1 GB memory (12%) allocated.*

![T10: after the reboot the services are active and "resume" brings the four VMs b](05-validation-tests/02-t10.jpg)

*T10: after the reboot the services are active and "resume" brings the four VMs back to Running (the errors only say that nothing was left to resume).*

## High availability (Raft, floating IP, NFS)

![Architecture after the high-availability phase: three front-ends in a Raft clust](06-high-availability/01-architecture-after-the-highavailability-phase-three.jpg)

*Architecture after the high-availability phase: three front-ends in a Raft cluster, one floating IP and one NFS server.*

![Shared storage test: one1 sees the files written by one1, one2 and one3 on the N](06-high-availability/02-shared-storage-test.jpg)

*Shared storage test: one1 sees the files written by one1, one2 and one3 on the NFS share.*

![The cluster of three servers: one leader, two followers, same term, index and co](06-high-availability/03-the-cluster-of-three-servers-one.jpg)

*The cluster of three servers: one leader, two followers, same term, index and commit on all three.*

![The Sunstone login page on the floating IP, over HTTPS.](06-high-availability/04-the-sunstone-login-page-on-the.jpg)

*The Sunstone login page on the floating IP, over HTTPS.*

![T11: initial state; only one2 holds the floating IP 192.168.56.10 (top to bottom](06-high-availability/05-t11.jpg)

*T11: initial state; only one2 holds the floating IP 192.168.56.10 (top to bottom: one1, one2, one3).*

![T12: after stopping the leader, one1 (server-0) becomes the new leader and carri](06-high-availability/06-t12.jpg)

*T12: after stopping the leader, one1 (server-0) becomes the new leader and carries the floating IP; the stopped server shows "error".*

![T12: ping from Windows to the floating IP after the failover: 4 sent, 4 received](06-high-availability/07-t12.jpg)

*T12: ping from Windows to the floating IP after the failover: 4 sent, 4 received.*

![T14: the stopped server is started again, becomes a follower and has received th](06-high-availability/08-t14.jpg)

*T14: the stopped server is started again, becomes a follower and has received the group created during its absence (T13).*

![T15: the leader one3 is stopped (server-2 in error); server-0 takes over.](06-high-availability/09-t15.jpg)

*T15: the leader one3 is stopped (server-2 in error); server-0 takes over.*

![T15: the Sunstone dashboard stays reachable on the floating IP while the former ](06-high-availability/10-t15.jpg)

*T15: the Sunstone dashboard stays reachable on the floating IP while the former leader is down.*

![T15: 396 pings sent to the floating IP during the failover, 395 received: one pa](06-high-availability/11-t15.jpg)

*T15: 396 pings sent to the floating IP during the failover, 395 received: one packet lost.*

![T15: the stopped server is back as a follower; the three servers show the same i](06-high-availability/12-t15.jpg)

*T15: the stopped server is back as a follower; the three servers show the same index (90).*

![T16: with a VM running, the leader (the hypervisor front-end) is stopped; from t](06-high-availability/13-t16.jpg)

*T16: with a VM running, the leader (the hypervisor front-end) is stopped; from the new leader the host is still "on" and alphine-01 is running.*

![T16: ping to the VM during the whole test and the VM running again after a power](06-high-availability/14-t16.jpg)

*T16: ping to the VM during the whole test and the VM running again after a power-off and resume ordered from the new leader.*

![T16: the stopped server returns as a follower; term 8, index 213 on all servers.](06-high-availability/15-t16.jpg)

*T16: the stopped server returns as a follower; term 8, index 213 on all servers.*

![T17: the backup is loaded in a temporary database; the live and restored row cou](06-high-availability/16-t17.jpg)

*T17: the backup is loaded in a temporary database; the live and restored row counts are identical (4/4, 4/4, 5/5, 2/2).*

## Monitoring and alerts

![Prometheus targets: the four nodes and Prometheus itself are all UP, with scrape](07-monitoring/01-prometheus-targets.jpg)

*Prometheus targets: the four nodes and Prometheus itself are all UP, with scrape times of 47 to 83 ms.*

![Grafana data source: "Successfully queried the Prometheus API".](07-monitoring/02-grafana-data-source.jpg)

*Grafana data source: "Successfully queried the Prometheus API".*

![Grafana dashboard Node Exporter Full for one1: CPU, memory, disk and network ove](07-monitoring/03-grafana-dashboard-node-exporter-full-for.jpg)

*Grafana dashboard Node Exporter Full for one1: CPU, memory, disk and network over the last 30 minutes.*

![The exporter of nfs1 is stopped: its alert is Firing, the other three are Normal](07-monitoring/04-the-exporter-of-nfs1-is-stopped.jpg)

*The exporter of nfs1 is stopped: its alert is Firing, the other three are Normal. In the right column, 1 means "condition true", it is not the value of "up".*

![The exporter is started again: all four servers are back to Normal.](07-monitoring/05-the-exporter-is-started-again-all.jpg)

*The exporter is started again: all four servers are back to Normal.*

## Host firewalls (ufw)

![nfs1: the firewall is enabled (default deny incoming); a new SSH login from the ](08-firewalls/01-nfs1.jpg)

*nfs1: the firewall is enabled (default deny incoming); a new SSH login from the Windows PC still works.*

![From the Windows PC: NFS port 2049 is now blocked (TcpTestSucceeded False) while](08-firewalls/02-from-the-windows-pc.jpg)

*From the Windows PC: NFS port 2049 is now blocked (TcpTestSucceeded False) while SSH port 22 stays open (True).*

![one3: the rules are added while the firewall is still off, and checked before en](08-firewalls/03-one3.jpg)

*one3: the rules are added while the firewall is still off, and checked before enabling.*

![From the Windows PC: ports 9100 (metrics) and 2633 (OpenNebula API) are blocked.](08-firewalls/04-from-the-windows-pc.jpg)

*From the Windows PC: ports 9100 (metrics) and 2633 (OpenNebula API) are blocked.*

![From the Windows PC: SSH port 22 on one3 answers (True).](08-firewalls/05-from-the-windows-pc.jpg)

*From the Windows PC: SSH port 22 on one3 answers (True).*

![After enabling the firewall on one3: the three Raft servers show the same term a](08-firewalls/06-after-enabling-the-firewall-on-one3.jpg)

*After enabling the firewall on one3: the three Raft servers show the same term and the same index and commit.*

![The fallback timer is cancelled and the firewall stays active, with the SSH rule](08-firewalls/07-the-fallback-timer-is-cancelled-and.jpg)

*The fallback timer is cancelled and the firewall stays active, with the SSH rule, the trusted servers and the web ports.*

![one2: a 10-minute fallback timer is set, the firewall is enabled and the rules a](08-firewalls/08-one2.jpg)

*one2: a 10-minute fallback timer is set, the firewall is enabled and the rules are listed.*

![After the firewall on one2: term 20, index and commit 360 on all three servers, ](08-firewalls/09-after-the-firewall-on-one2-term.jpg)

*After the firewall on one2: term 20, index and commit 360 on all three servers, no extra election.*

![From the Windows PC: 9100 and 2633 are blocked (False), SSH 22 is open (True).](08-firewalls/10-from-the-windows-pc.jpg)

*From the Windows PC: 9100 and 2633 are blocked (False), SSH 22 is open (True).*

![Baseline on one1: addresses, DEFAULT_FORWARD_POLICY="DROP" (to be changed) and t](08-firewalls/11-baseline-on-one1.jpg)

*Baseline on one1: addresses, DEFAULT_FORWARD_POLICY="DROP" (to be changed) and the services that listen.*

![one1: forward policy set to ACCEPT, rules added, 15-minute fallback timer, firew](08-firewalls/12-one1.jpg)

*one1: forward policy set to ACCEPT, rules added, 15-minute fallback timer, firewall enabled. The line "allow (routed)" confirms the forwarding.*

![The firewall is active, the FORWARD policy is ACCEPT, the NAT MASQUERADE rule is](08-firewalls/13-the-firewall-is-active-the-forward.jpg)

*The firewall is active, the FORWARD policy is ACCEPT, the NAT MASQUERADE rule is intact, and OpenNebula's own "opennebula" chain is loaded for the running VM.*

![The decisive test: the command typed on one1 logs into the VM and pings from ins](08-firewalls/14-the-decisive-test.jpg)

*The decisive test: the command typed on one1 logs into the VM and pings from inside it. The gateway 172.16.100.1 answers and so does 8.8.8.8 (0% loss, TTL 114, one hop lower than the host's own 115 because the VM traffic passes through the NAT).*

## Autoscaling with OneFlow

![OneFlow and OneGate enabled on one3 (both "active"). The first attempt failed wi](09-autoscaling/01-oneflow-and-onegate-enabled-on-one3.jpg)

*OneFlow and OneGate enabled on one3 (both "active"). The first attempt failed with a connection error to localhost:2474 because OneFlow was not started yet.*

![The service enters SCALING: the second VM (web_1) is created automatically but s](09-autoscaling/02-the-service-enters-scaling-the-second.jpg)

*The service enters SCALING: the second VM (web_1) is created automatically but stays "pend" while web_0 runs.*

![oneflow show: service state SCALING, cardinality 2, with the elasticity rule "CP](09-autoscaling/03-oneflow-show.jpg)

*oneflow show: service state SCALING, cardinality 2, with the elasticity rule "CPU[107.59] > 60", then the clean-up commands.*

![A permanent template (ID 4) with a scale-up policy (CPU above 60, add one VM) an](09-autoscaling/04-a-permanent-template-id-4-with.jpg)

*A permanent template (ID 4) with a scale-up policy (CPU above 60, add one VM) and a scale-down policy (CPU below 20, remove one VM).*

![Clean state afterwards: only the template remains, the host shows 4 VMs and 400 ](09-autoscaling/05-clean-state-afterwards.jpg)

*Clean state afterwards: only the template remains, the host shows 4 VMs and 400 / 500 CPU, as before the test.*

## Reboot of the whole infrastructure

![On one1 after the restart: the firewall is active, one leader and two followers ](10-reboot-test/01-on-one1-after-the-restart-the.jpg)

*On one1 after the restart: the firewall is active, one leader and two followers with the same index (475) and commit (475), and the host one1 is "on" with its 4 VMs.*

![The four servers after the restart: ufw active, node_exporter active everywhere,](10-reboot-test/02-the-four-servers-after-the-restart.jpg)

*The four servers after the restart: ufw active, node_exporter active everywhere, Prometheus and Grafana active on one3.*

## Live validation session

![V1: one leader (server-1) and two followers, identical term, index and commit; t](11-live-validation/01-v1.jpg)

*V1: one leader (server-1) and two followers, identical term, index and commit; the host is "on" with 4 VMs and the firewall is active.*

![V2: the Sunstone dashboard over HTTPS on the floating IP: 4 virtual machines, 1 ](11-live-validation/02-v2.jpg)

*V2: the Sunstone dashboard over HTTPS on the floating IP: 4 virtual machines, 1 host.*

![V2: HTTP 302 from Nginx and the certificate subject (O = ISIMA Mahdia, CN = one.](11-live-validation/03-v2.jpg)

*V2: HTTP 302 from Nginx and the certificate subject (O = ISIMA Mahdia, CN = one.local).*

![V3: from inside VM 1, the gateway and the internet both answer with 0% loss; the](11-live-validation/04-v3.jpg)

*V3: from inside VM 1, the gateway and the internet both answer with 0% loss; the TTL of 114 shows the packets pass through the host NAT.*

![V4: the three security groups (IDs 100, 101, 102) exist.](11-live-validation/05-v4.jpg)

*V4: the three security groups (IDs 100, 101, 102) exist.*

![V5: alice's third VM is refused by the quota.](11-live-validation/06-v5.jpg)

*V5: alice's third VM is refused by the quota.*

![V6: the alert "Server down" is Firing after the exporter of nfs1 is stopped.](11-live-validation/07-v6.jpg)

*V6: the alert "Server down" is Firing after the exporter of nfs1 is stopped.*

![V6: the alert is back to Normal after the exporter is restarted.](11-live-validation/08-v6.jpg)

*V6: the alert is back to Normal after the exporter is restarted.*

![V7: from Windows, NFS port 2049 is blocked (TcpTestSucceeded False) and SSH port](11-live-validation/09-v7.jpg)

*V7: from Windows, NFS port 2049 is blocked (TcpTestSucceeded False) and SSH port 22 is open (True).*

![V7: ufw on nfs1 is active with default deny incoming; SSH and the three front-en](11-live-validation/10-v7.jpg)

*V7: ufw on nfs1 is active with default deny incoming; SSH and the three front-ends are allowed.*

![V8: after the service of the leader one2 is stopped, one2 shows "error" and one3](11-live-validation/11-v8.jpg)

*V8: after the service of the leader one2 is stopped, one2 shows "error" and one3 (server-2) is the new leader, term 35.*

![V8: the floating IP 192.168.56.10 is now carried by one3.](11-live-validation/12-v8.jpg)

*V8: the floating IP 192.168.56.10 is now carried by one3.*

![V8: continuous ping to the floating IP during the failover: 356 sent, 355 receiv](11-live-validation/13-v8.jpg)

*V8: continuous ping to the floating IP during the failover: 356 sent, 355 received, one packet lost.*
