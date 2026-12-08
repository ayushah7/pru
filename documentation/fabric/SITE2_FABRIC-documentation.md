# SITE2_FABRIC

## Table of Contents

- [Fabric Switches and Management IP](#fabric-switches-and-management-ip)
  - [Fabric Switches with inband Management IP](#fabric-switches-with-inband-management-ip)
- [Fabric Topology](#fabric-topology)
- [Fabric IP Allocation](#fabric-ip-allocation)
  - [Fabric Point-To-Point Links](#fabric-point-to-point-links)
  - [Point-To-Point Links Node Allocation](#point-to-point-links-node-allocation)
  - [Loopback Interfaces (BGP EVPN Peering)](#loopback-interfaces-bgp-evpn-peering)
  - [Loopback0 Interfaces Node Allocation](#loopback0-interfaces-node-allocation)
  - [VTEP Loopback VXLAN Tunnel Source Interfaces (VTEPs Only)](#vtep-loopback-vxlan-tunnel-source-interfaces-vteps-only)
  - [VTEP Loopback Node allocation](#vtep-loopback-node-allocation)

## Fabric Switches and Management IP

| POD | Type | Node | Management IP | Platform | Provisioned in CloudVision | Serial Number |
| --- | ---- | ---- | ------------- | -------- | -------------------------- | ------------- |
| SITE2_FABRIC | leaf | S2-LEAF1 | 192.168.0.22/24 | vEOS-lab | Provisioned | - |
| SITE2_FABRIC | leaf | S2-LEAF2 | 192.168.0.23/24 | vEOS-lab | Provisioned | - |
| SITE2_FABRIC | leaf | S2-LEAF3 | 192.168.0.24/24 | vEOS-lab | Provisioned | - |
| SITE2_FABRIC | leaf | S2-LEAF4 | 192.168.0.25/24 | vEOS-lab | Provisioned | - |
| SITE2_FABRIC | leaf | S2-LEAF5 | 192.168.0.26/24 | vEOS-lab | Provisioned | - |
| SITE2_FABRIC | leaf | S2-LEAF6 | 192.168.0.27/24 | vEOS-lab | Provisioned | - |
| SITE2_FABRIC | leaf | S2-LEAF7 | 192.168.0.28/24 | vEOS-lab | Provisioned | - |
| SITE2_FABRIC | leaf | S2-LEAF8 | 192.168.0.29/24 | vEOS-lab | Provisioned | - |
| SITE2_FABRIC | l3spine | S2-SPLINE1 | 192.168.0.20/24 | vEOS-lab | Provisioned | - |
| SITE2_FABRIC | l3spine | S2-SPLINE2 | 192.168.0.21/24 | vEOS-lab | Provisioned | - |

> Provision status is based on Ansible inventory declaration and do not represent real status from CloudVision.

### Fabric Switches with inband Management IP

| POD | Type | Node | Management IP | Inband Interface |
| --- | ---- | ---- | ------------- | ---------------- |

## Fabric Topology

| Type | Node | Node Interface | Peer Type | Peer Node | Peer Interface |
| ---- | ---- | -------------- | --------- | --------- | -------------- |
| leaf | S2-LEAF1 | Ethernet1 | mlag_peer | S2-LEAF2 | Ethernet1 |
| leaf | S2-LEAF1 | Ethernet2 | l3spine | S2-SPLINE1 | Ethernet2 |
| leaf | S2-LEAF1 | Ethernet3 | l3spine | S2-SPLINE2 | Ethernet2 |
| leaf | S2-LEAF1 | Ethernet6 | mlag_peer | S2-LEAF2 | Ethernet6 |
| leaf | S2-LEAF2 | Ethernet2 | l3spine | S2-SPLINE1 | Ethernet3 |
| leaf | S2-LEAF2 | Ethernet3 | l3spine | S2-SPLINE2 | Ethernet3 |
| leaf | S2-LEAF3 | Ethernet1 | mlag_peer | S2-LEAF4 | Ethernet1 |
| leaf | S2-LEAF3 | Ethernet2 | l3spine | S2-SPLINE1 | Ethernet4 |
| leaf | S2-LEAF3 | Ethernet3 | l3spine | S2-SPLINE2 | Ethernet4 |
| leaf | S2-LEAF3 | Ethernet6 | mlag_peer | S2-LEAF4 | Ethernet6 |
| leaf | S2-LEAF4 | Ethernet2 | l3spine | S2-SPLINE1 | Ethernet5 |
| leaf | S2-LEAF4 | Ethernet3 | l3spine | S2-SPLINE2 | Ethernet5 |
| leaf | S2-LEAF5 | Ethernet1 | mlag_peer | S2-LEAF6 | Ethernet1 |
| leaf | S2-LEAF5 | Ethernet2 | l3spine | S2-SPLINE1 | Ethernet7 |
| leaf | S2-LEAF5 | Ethernet3 | l3spine | S2-SPLINE2 | Ethernet7 |
| leaf | S2-LEAF5 | Ethernet4 | leaf | S2-LEAF7 | Ethernet2 |
| leaf | S2-LEAF5 | Ethernet5 | leaf | S2-LEAF8 | Ethernet2 |
| leaf | S2-LEAF5 | Ethernet6 | mlag_peer | S2-LEAF6 | Ethernet6 |
| leaf | S2-LEAF6 | Ethernet2 | l3spine | S2-SPLINE1 | Ethernet8 |
| leaf | S2-LEAF6 | Ethernet3 | l3spine | S2-SPLINE2 | Ethernet8 |
| leaf | S2-LEAF6 | Ethernet4 | leaf | S2-LEAF7 | Ethernet3 |
| leaf | S2-LEAF6 | Ethernet5 | leaf | S2-LEAF8 | Ethernet3 |
| l3spine | S2-SPLINE1 | Ethernet1 | mlag_peer | S2-SPLINE2 | Ethernet1 |
| l3spine | S2-SPLINE1 | Ethernet6 | mlag_peer | S2-SPLINE2 | Ethernet6 |

## Fabric IP Allocation

### Fabric Point-To-Point Links

| Uplink IPv4 Pool | Available Addresses | Assigned addresses | Assigned Address % |
| ---------------- | ------------------- | ------------------ | ------------------ |

### Point-To-Point Links Node Allocation

| Node | Node Interface | Node IP Address | Peer Node | Peer Interface | Peer IP Address |
| ---- | -------------- | --------------- | --------- | -------------- | --------------- |

### Loopback Interfaces (BGP EVPN Peering)

| Loopback Pool | Available Addresses | Assigned addresses | Assigned Address % |
| ------------- | ------------------- | ------------------ | ------------------ |
| 10.2.252.0/24 | 256 | 2 | 0.79 % |

### Loopback0 Interfaces Node Allocation

| POD | Node | Loopback0 |
| --- | ---- | --------- |
| SITE2_FABRIC | S2-SPLINE1 | 10.2.252.1/32 |
| SITE2_FABRIC | S2-SPLINE2 | 10.2.252.2/32 |

### VTEP Loopback VXLAN Tunnel Source Interfaces (VTEPs Only)

| VTEP Loopback Pool | Available Addresses | Assigned addresses | Assigned Address % |
| ------------------ | ------------------- | ------------------ | ------------------ |

### VTEP Loopback Node allocation

| POD | Node | Loopback1 |
| --- | ---- | --------- |
