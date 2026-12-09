# S2-LEAF1

## Table of Contents

- [Management](#management)
  - [Management Interfaces](#management-interfaces)
  - [IP Name Servers](#ip-name-servers)
  - [NTP](#ntp)
  - [Management API HTTP](#management-api-http)
- [Authentication](#authentication)
  - [Local Users](#local-users)
  - [Enable Password](#enable-password)
  - [AAA Authentication](#aaa-authentication)
  - [AAA Authorization](#aaa-authorization)
- [MLAG](#mlag)
  - [MLAG Summary](#mlag-summary)
  - [MLAG Device Configuration](#mlag-device-configuration)
- [Spanning Tree](#spanning-tree)
  - [Spanning Tree Summary](#spanning-tree-summary)
  - [Spanning Tree Device Configuration](#spanning-tree-device-configuration)
- [Internal VLAN Allocation Policy](#internal-vlan-allocation-policy)
  - [Internal VLAN Allocation Policy Summary](#internal-vlan-allocation-policy-summary)
  - [Internal VLAN Allocation Policy Device Configuration](#internal-vlan-allocation-policy-device-configuration)
- [VLANs](#vlans)
  - [VLANs Summary](#vlans-summary)
  - [VLANs Device Configuration](#vlans-device-configuration)
- [Interfaces](#interfaces)
  - [Ethernet Interfaces](#ethernet-interfaces)
  - [Port-Channel Interfaces](#port-channel-interfaces)
  - [VLAN Interfaces](#vlan-interfaces)
- [Routing](#routing)
  - [Service Routing Protocols Model](#service-routing-protocols-model)
  - [IP Routing](#ip-routing)
  - [IPv6 Routing](#ipv6-routing)
  - [Static Routes](#static-routes)
- [Multicast](#multicast)
  - [IP IGMP Snooping](#ip-igmp-snooping)
- [VRF Instances](#vrf-instances)
  - [VRF Instances Summary](#vrf-instances-summary)
  - [VRF Instances Device Configuration](#vrf-instances-device-configuration)
- [EOS CLI Device Configuration](#eos-cli-device-configuration)

## Management

### Management Interfaces

#### Management Interfaces Summary

##### IPv4

| Management Interface | Description | Type | VRF | IP Address | Gateway |
| -------------------- | ----------- | ---- | --- | ---------- | ------- |
| Management1 | OOB_MANAGEMENT | oob | default | 192.168.0.22/24 | 192.168.0.1 |

##### IPv6

| Management Interface | Description | Type | VRF | IPv6 Address | IPv6 Gateway | ND RA Disabled | ND RA RX Accept | ND Managed Config Flag | ND Other Config Flag | ND Cache | ND RA DNS Servers |
| -------------------- | ----------- | ---- | --- | ------------ | ------------ | -------------- | --------------- | ---------------------- | -------------------- | -------- | ----------------- |
| Management1 | OOB_MANAGEMENT | oob | default | - | - | - | - | - | - | - | - |

#### Management Interfaces Device Configuration

```eos
!
interface Management1
   description OOB_MANAGEMENT
   no shutdown
   ip address 192.168.0.22/24
```

### IP Name Servers

#### IP Name Servers Summary

| Name Server | VRF | Priority |
| ----------- | --- | -------- |
| 8.8.4.4 | default | - |
| 8.8.8.8 | default | - |

#### IP Name Servers Device Configuration

```eos
ip name-server vrf default 8.8.4.4
ip name-server vrf default 8.8.8.8
```

### NTP

#### NTP Summary

##### NTP Servers

NTP servers VRF: default

| Server | Preferred | Burst | iBurst | Version | Min Poll | Max Poll | Local-interface | Key |
| ------ | --------- | ----- | ------ | ------- | -------- | -------- | --------------- | --- |
| pool.ntp.org | - | - | - | - | - | - | - | - |
| time.google.com | True | - | - | - | - | - | - | - |

#### NTP Device Configuration

```eos
!
ntp server pool.ntp.org
ntp server time.google.com prefer
```

### Management API HTTP

#### Management API HTTP Summary

| HTTP | HTTPS | UNIX-Socket | Default Services | Session Timeout |
| ---- | ----- | ----------- | ---------------- | --------------- |
| False | True | - | - | 1440 minutes |

#### Management API VRF Access

| VRF Name | IPv4 ACL | IPv6 ACL |
| -------- | -------- | -------- |
| default | - | - |

#### Management API HTTP Device Configuration

```eos
!
management api http-commands
   protocol https
   no shutdown
   !
   vrf default
      no shutdown
```

## Authentication

### Local Users

#### Local Users Summary

| User | Privilege | Role | Disabled | Shell |
| ---- | --------- | ---- | -------- | ----- |
| ansible | 15 | network-admin | False | - |
| cvpadmin | 15 | network-admin | False | - |

#### Local Users Device Configuration

```eos
!
username ansible privilege 15 role network-admin secret sha512 <removed>
username cvpadmin privilege 15 role network-admin secret sha512 <removed>
```

### Enable Password

Enable password has been disabled

### AAA Authentication

#### AAA Authentication Summary

| Type | Sub-type | User Stores |
| ---- | -------- | ---------- |

Policy local allow-nopassword-remote-login has been enabled.

#### AAA Authentication Device Configuration

```eos
aaa authentication policy local allow-nopassword-remote-login
!
```

### AAA Authorization

#### AAA Authorization Summary

| Type | User Stores |
| ---- | ----------- |
| Exec | local |

Authorization for configuration commands is disabled.

#### AAA Authorization Device Configuration

```eos
aaa authorization exec default local
!
```

## MLAG

### MLAG Summary

| Domain-id | Local-interface | Peer-address | Peer-link |
| --------- | --------------- | ------------ | --------- |
| SITE2_IDF1 | Vlan4094 | 192.168.3.1 | Port-Channel1 |

Dual primary detection is disabled.

### MLAG Device Configuration

```eos
!
mlag configuration
   domain-id SITE2_IDF1
   local-interface Vlan4094
   peer-address 192.168.3.1
   peer-link Port-Channel1
   reload-delay mlag 300
   reload-delay non-mlag 330
```

## Spanning Tree

### Spanning Tree Summary

STP mode: **mstp**

#### MSTP Instance and Priority

| Instance(s) | Priority |
| -------- | -------- |
| 0 | 16384 |

#### Global Spanning-Tree Settings

- Spanning Tree disabled for VLANs: **4094**

### Spanning Tree Device Configuration

```eos
!
spanning-tree mode mstp
no spanning-tree vlan-id 4094
spanning-tree mst 0 priority 16384
```

## Internal VLAN Allocation Policy

### Internal VLAN Allocation Policy Summary

| Policy Allocation | Range Beginning | Range Ending |
| ----------------- | --------------- | ------------ |
| ascending | 1006 | 1199 |

### Internal VLAN Allocation Policy Device Configuration

```eos
!
vlan internal order ascending range 1006 1199
```

## VLANs

### VLANs Summary

| VLAN ID | Name | Trunk Groups |
| ------- | ---- | ------------ |
| 10 | DATA | - |
| 20 | VOICE | - |
| 30 | GUEST | - |
| 4094 | MLAG | MLAG |

### VLANs Device Configuration

```eos
!
vlan 10
   name DATA
!
vlan 20
   name VOICE
!
vlan 30
   name GUEST
!
vlan 4094
   name MLAG
   trunk group MLAG
```

## Interfaces

### Ethernet Interfaces

#### Ethernet Interfaces Summary

##### L2

| Interface | Description | Mode | VLANs | Native VLAN | Trunk Group | Channel-Group |
| --------- | ----------- | ---- | ----- | ----------- | ----------- | ------------- |
| Ethernet1 | MLAG_S2-LEAF2_Ethernet1 | *trunk | *- | *- | *MLAG | 1 |
| Ethernet2 | L2_S2-SPLINE1_Ethernet2 | *trunk | *10,20,30 | *- | *- | 2 |
| Ethernet3 | L2_S2-SPLINE2_Ethernet2 | *trunk | *10,20,30 | *- | *- | 2 |
| Ethernet4 | SERVER_S2-HOST1_Eth1 | *access | *10 | *- | *- | 4 |
| Ethernet6 | MLAG_S2-LEAF2_Ethernet6 | *trunk | *- | *- | *MLAG | 1 |
| Ethernet7 | SWITCH_EXTERNAL-UPLINK_EXT-RTR1-Eth1/1 | *trunk | *10,20,30 | *- | *- | 201 |
| Ethernet8 | SWITCH_EXTERNAL-UPLINK_EXT-RTR2-Eth1/1 | *trunk | *10,20,30 | *- | *- | 201 |
| Ethernet10 | Staging Quarantine | access | 999 | - | - | - |
| Ethernet11 | Staging Quarantine | access | 999 | - | - | - |
| Ethernet12 | Staging Quarantine | access | 999 | - | - | - |
| Ethernet13 | Staging Quarantine | access | 999 | - | - | - |
| Ethernet14 | Staging Quarantine | access | 999 | - | - | - |
| Ethernet15 | Staging Quarantine | access | 999 | - | - | - |
| Ethernet16 | Staging Quarantine | access | 999 | - | - | - |
| Ethernet17 | Staging Quarantine | access | 999 | - | - | - |
| Ethernet18 | Staging Quarantine | access | 999 | - | - | - |
| Ethernet19 | Staging Quarantine | access | 999 | - | - | - |
| Ethernet20 | Staging Quarantine | access | 999 | - | - | - |
| Ethernet21 | Staging Quarantine | access | 999 | - | - | - |
| Ethernet22 | Staging Quarantine | access | 999 | - | - | - |
| Ethernet23 | Staging Quarantine | access | 999 | - | - | - |
| Ethernet24 | Staging Quarantine | access | 999 | - | - | - |

*Inherited from Port-Channel Interface

#### Ethernet Interfaces Device Configuration

```eos
!
interface Ethernet1
   description MLAG_S2-LEAF2_Ethernet1
   no shutdown
   channel-group 1 mode active
!
interface Ethernet2
   description L2_S2-SPLINE1_Ethernet2
   no shutdown
   channel-group 2 mode active
!
interface Ethernet3
   description L2_S2-SPLINE2_Ethernet2
   no shutdown
   channel-group 2 mode active
!
interface Ethernet4
   description SERVER_S2-HOST1_Eth1
   no shutdown
   no snmp trap link-change
   channel-group 4 mode active
!
interface Ethernet6
   description MLAG_S2-LEAF2_Ethernet6
   no shutdown
   channel-group 1 mode active
!
interface Ethernet7
   description SWITCH_EXTERNAL-UPLINK_EXT-RTR1-Eth1/1
   no shutdown
   channel-group 201 mode active
!
interface Ethernet8
   description SWITCH_EXTERNAL-UPLINK_EXT-RTR2-Eth1/1
   no shutdown
   channel-group 201 mode active
!
interface Ethernet10
   description Staging Quarantine
   no shutdown
   switchport access vlan 999
   switchport mode access
   switchport
   no snmp trap link-change
   spanning-tree portfast
!
interface Ethernet11
   description Staging Quarantine
   no shutdown
   switchport access vlan 999
   switchport mode access
   switchport
   no snmp trap link-change
   spanning-tree portfast
!
interface Ethernet12
   description Staging Quarantine
   no shutdown
   switchport access vlan 999
   switchport mode access
   switchport
   no snmp trap link-change
   spanning-tree portfast
!
interface Ethernet13
   description Staging Quarantine
   no shutdown
   switchport access vlan 999
   switchport mode access
   switchport
   no snmp trap link-change
   spanning-tree portfast
!
interface Ethernet14
   description Staging Quarantine
   no shutdown
   switchport access vlan 999
   switchport mode access
   switchport
   no snmp trap link-change
   spanning-tree portfast
!
interface Ethernet15
   description Staging Quarantine
   no shutdown
   switchport access vlan 999
   switchport mode access
   switchport
   no snmp trap link-change
   spanning-tree portfast
!
interface Ethernet16
   description Staging Quarantine
   no shutdown
   switchport access vlan 999
   switchport mode access
   switchport
   no snmp trap link-change
   spanning-tree portfast
!
interface Ethernet17
   description Staging Quarantine
   no shutdown
   switchport access vlan 999
   switchport mode access
   switchport
   no snmp trap link-change
   spanning-tree portfast
!
interface Ethernet18
   description Staging Quarantine
   no shutdown
   switchport access vlan 999
   switchport mode access
   switchport
   no snmp trap link-change
   spanning-tree portfast
!
interface Ethernet19
   description Staging Quarantine
   no shutdown
   switchport access vlan 999
   switchport mode access
   switchport
   no snmp trap link-change
   spanning-tree portfast
!
interface Ethernet20
   description Staging Quarantine
   no shutdown
   switchport access vlan 999
   switchport mode access
   switchport
   no snmp trap link-change
   spanning-tree portfast
!
interface Ethernet21
   description Staging Quarantine
   no shutdown
   switchport access vlan 999
   switchport mode access
   switchport
   no snmp trap link-change
   spanning-tree portfast
!
interface Ethernet22
   description Staging Quarantine
   no shutdown
   switchport access vlan 999
   switchport mode access
   switchport
   no snmp trap link-change
   spanning-tree portfast
!
interface Ethernet23
   description Staging Quarantine
   no shutdown
   switchport access vlan 999
   switchport mode access
   switchport
   no snmp trap link-change
   spanning-tree portfast
!
interface Ethernet24
   description Staging Quarantine
   no shutdown
   switchport access vlan 999
   switchport mode access
   switchport
   no snmp trap link-change
   spanning-tree portfast
```

### Port-Channel Interfaces

#### Port-Channel Interfaces Summary

##### L2

| Interface | Description | Mode | VLANs | Native VLAN | Trunk Group | LACP Fallback Timeout | LACP Fallback Mode | MLAG ID | EVPN ESI |
| --------- | ----------- | ---- | ----- | ----------- | ----------- | --------------------- | ------------------ | ------- | -------- |
| Port-Channel1 | MLAG_S2-LEAF2_Port-Channel1 | trunk | - | - | MLAG | - | - | - | - |
| Port-Channel2 | L2_SITE2_SPINE_GROUP_Port-Channel2 | trunk | 10,20,30 | - | - | - | - | 2 | - |
| Port-Channel4 | SERVER_S2-HOST1 | access | 10 | - | - | - | - | 4 | - |
| Port-Channel201 | Uplink to External Router | trunk | 10,20,30 | - | - | - | - | - | - |

#### Port-Channel Interfaces Device Configuration

```eos
!
interface Port-Channel1
   description MLAG_S2-LEAF2_Port-Channel1
   no shutdown
   switchport mode trunk
   switchport trunk group MLAG
   switchport
!
interface Port-Channel2
   description L2_SITE2_SPINE_GROUP_Port-Channel2
   no shutdown
   switchport trunk allowed vlan 10,20,30
   switchport mode trunk
   switchport
   mlag 2
!
interface Port-Channel4
   description SERVER_S2-HOST1
   no shutdown
   switchport access vlan 10
   switchport mode access
   switchport
   mlag 4
   spanning-tree portfast
!
interface Port-Channel201
   description Uplink to External Router
   no shutdown
   switchport trunk allowed vlan 10,20,30
   switchport mode trunk
   switchport
```

### VLAN Interfaces

#### VLAN Interfaces Summary

| Interface | Description | VRF | MTU | Shutdown |
| --------- | ----------- | --- | --- | -------- |
| Vlan4094 | MLAG | default | 1500 | False |

##### IPv4

| Interface | VRF | IP Address | IP Address Virtual | IP Router Virtual Address | ACL In | ACL Out |
| --------- | --- | ---------- | ------------------ | ------------------------- | ------ | ------- |
| Vlan4094 | default | 192.168.3.0/31 | - | - | - | - |

#### VLAN Interfaces Device Configuration

```eos
!
interface Vlan4094
   description MLAG
   no shutdown
   mtu 1500
   no autostate
   ip address 192.168.3.0/31
```

## Routing

### Service Routing Protocols Model

Multi agent routing protocol model enabled

```eos
!
service routing protocols model multi-agent
```

### IP Routing

#### IP Routing Summary

| VRF | Routing Enabled |
| --- | --------------- |
| default | False |

#### IP Routing Device Configuration

```eos
```

### IPv6 Routing

#### IPv6 Routing Summary

| VRF | Routing Enabled |
| --- | --------------- |
| default | False |
| default | false |

### Static Routes

#### Static Routes Summary

| VRF | Destination Prefix | Next Hop IP | Exit interface | Administrative Distance | Tag | Route Name | Metric |
| --- | ------------------ | ----------- | -------------- | ----------------------- | --- | ---------- | ------ |
| default | 0.0.0.0/0 | 192.168.0.1 | - | 1 | - | - | - |

#### Static Routes Device Configuration

```eos
!
ip route 0.0.0.0/0 192.168.0.1
```

## Multicast

### IP IGMP Snooping

#### IP IGMP Snooping Summary

| IGMP Snooping | Fast Leave | Interface Restart Query | Proxy | Restart Query Interval | Robustness Variable |
| ------------- | ---------- | ----------------------- | ----- | ---------------------- | ------------------- |
| Disabled | - | - | - | - | - |

#### IP IGMP Snooping Device Configuration

```eos
!
no ip igmp snooping
```

## VRF Instances

### VRF Instances Summary

| VRF Name | IP Routing |
| -------- | ---------- |

### VRF Instances Device Configuration

```eos
```

## EOS CLI Device Configuration

```eos
!
daemon TerminAttr
 exec /usr/bin/TerminAttr -cvopt onprem.addr=192.168.0.5:9910 -cvopt onprem.auth=token,/tmp/token -cvopt onprem.vrf=default -cvopt cvaas.addr=apiserver.cv-prod-us-4.arista.io:443 -cvopt cvaas.auth=token-secure,/tmp/onboarding-token -cvopt cvaas.vrf=default -disableaaa -smashexcludes=ale,flexCounter,hardware,kni,pulse,strata -ingestexclude=/Sysdb/cell/1/agent,/Sysdb/cell/2/agent -taillogs
 no shutdown
agent KernelFib environment KERNELFIB_PROGRAM_ALL_ECMP='true'
username cwomble secret *
username cwomble ssh-key ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDOZFQIhHNghkuJryYiNyFUbkVPyGH2tU1gFuoJ/wDDg420VY9tb1OQn7k+XoDaVWWoEoOek07sJzns0Yy7WYUhgHP3T8Q3qW2DRjRDCUgUXnt9iW9N/axh4U4OP71UbWJNw3D6b5JE4EWt56okFcR6eSAyyKoYZvUAiCX1oUGVbRDz0cTNTbbnYHXp8DFBM/3fLNrO7Ntif+1ZtY8IQoZoDaOZpQLqTt40QGBAJgyXy0xP3urSaSJP2alSZP0g2IY9WebHaJAKnzP+SCuU4pMpcWYE3EoevYB6RLy12WylXq7Ht8sy2cjB9HH19BM4lNvRJ7ArjsL8enBP4OdqdyCH/SfLy6YrQ2EFidNpxnGBNVxIA7lkK82jLGFiqKJJNapZW4nRljT+KVMFEh/NTDP61wYmUPCR331+e3TiKsapwcIN/Q1+20WBVf11RseChjLqZzu54y9PDw/MA8ra8mPbuenhNJ6Xw8nkZbeUr+o/jZHwTP0sTLFyv4uJKvOACBc=
username dlyssenko secret *
username dlyssenko ssh-key ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDNXb2O9ciq3TIVGJOh3/XARvlg45QUAo6FFB0p7rnAXAd+z7AzXg2j9uFQ9NTuiupFdYWDAXYg6RNcrX3vjoSBOxb/cnSYREG9GLB+aVyxZ8fPDN4wq4s+VQzrSmzvBZ+P7/Y4E4GAZiRE3MaK/cPIqFrbHhZYfrg8BBivenCK4ztEI/OYAGWzza/5v6Mx3fW1xGsgZtFO6epmv0/OqRq8WnwoJiXdn0INa0Yx3xI5JbBpUj49EHUXpwo1HB+SEIzy0WxSoy4gVBic7qEXG2alfUtOqNPmgU6MVE0uiKspdKqoF0NYEO/cLSwIgBENnGX4y2NvAxTfgrHub2z+WpA9/Mo65rNnKNQdQ8xOAVyoeXMHwGcRZYN3HkK5NK+7jb7RWHcIieb/+7LGhRAQg8BhY7h3I6cpA7qTF4j3UAJRH6zS7wVRNqDM40EgEmylA+w2qMt7E+csTjgNJ3KX/jY0AG8jWeR7cZhvTnIfkGw4u9fhmLQSW4LSJpztJ0T0Otc=
username ec2-user shell /bin/bash nopassword
username ec2-user ssh-key ssh-rsa ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQC2hwoxTZkbrA/rqlESwTiMNX71E+0wTxLEXA0dtn7NIEaB6Alg4AiKoM7MkLvlsXlPVLNujsNMYDDn54IiW+QbyYZJTS6DPfazjy1vGhhQevEiV2xnAywyE24GvE4cUgx88Yjo672+ZuB72GN0L5ViqvR9hSC3t6OAQJWISaYueJ4nZbuh6M1PckDsDvvrjf5notD08t3EpJvgeFe+zqYWwCbvalXCN4mlYPxNt3/13uCN35b16AiX70SSYr+B6MzqqGqtUexmNrjb5TqGfqA/EzLBebX0T9dlAsoTS8/Okk73R5tF2I9n0L5xObpF/ZlnL2OpXMjzSWWmWMoig4JXfcroD71qRhFnGhSLM2P1EoGVdcKFpn2XVMiogIjGA+TirzWyHF914Wv4Nm75qV4GCA79E5csCl0s2riUCYqQmCU4Wi2oPqV5l25Z6xvlS/ICwWA/Bgnoklc3NwPIB1JVEa5cl7ncasMFxLFHuIodoA/ihS0UfHRkr5yiK7/oBSE= nonroot@buildkitsandbox
username gcp-user secret *
username gcp-user ssh-key ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDGPEoZ2l67eEEwrlGfBAHPMx44IoqhyfjqXj2Ka4PxLuHgi1mv131VuCRlyWjOjddccyFUilfR1Bprdmd1Tj7o4Q11YQ138LOqFWJT3h0pxgHFdIHo70y4rI8aL15ixukZYa+g9KX8qTN+ZpFfea2d3CEFzMp+Y3xVPiWwLKzalq1JwT5J4MK2VHCbcnpN3zRON+gca/iZH9upA0WaXWJXNBnYXrgXFVGCJFk6Yl1ZXIGnEcKGe44c77zWgF4C66VhltsW999XD5vF31f6TTs25qxGScsiKMDg2uM1AzVg5KfxxhVy5HKd23YJJMytvUXL9h5Wq1HEEluSCcFtNI81
username mircea secret *
username mircea ssh-key ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABgQDw26o1dbfin+wgiYhiHybYebcYlS1EpucVdzfZASTkaMnCiaGy61mLtCaiZA82MEMNbkHLr9WgO2f9pHN2fiIiJc2gmlZPAUvSDzOHQapGuWzoPbeoKTaPyEzkDD5IzerV8wgMooaJOIWU9dWRjVPpUyj2GJ3JirC3HiLRnhkHFh3F+vUkEL81lMzJ/0HdnW3WrIjU6JnuOnpjiJ+np1OEPSbBdANT89tzaEm87QUioPQF7hHknKFUYK2Zqh5SXR6vQaLEcIhRqlAvZyjc95vDtYFWzqrdrHTdznyr8Hs/R2OeLmPGArGm6V8sGC9Q1bGfbhwjxvoWH9igUO6d82HKL2h8PJ1gXJU4XCb6Dkft7y0M4CDx6tIOo9jDxwFRtim9oC0uwxsRoXL4xCDYGH+jO4RAQSVxP6MQsJBEOvXez6whUev1lR91CiXmtUwQfzfmol03U8xMsBkdZ+Y4B7AkBUIpi/+8aEbMwRACyDZJB0+FzkYuWIYpiqoQ4pwUVw8=
username service shell /bin/bash secret sha512 $6$8Pi5u72E2kp9FwqK$9maq/CeuR1C3klucQkbgzVqfCv18X8fuHDbR71n5B0VB9r2jVztfBx7USCY0Ytn2KdxQcN4OcHoxW3YQNzQ2A1
!

```
