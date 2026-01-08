Telecommunications Foundations – Protocol, QoS \& Network Analysis

Overview



This repository contains graduate-level telecommunications experiments focused on protocol behavior, Quality of Service (QoS) mechanisms, congestion, and cross-layer performance analysis in IP networks.

The work combines simulation-based analysis using OMNeT++ (INET framework) and QualNet to study how routing, scheduling, and traffic conditioning affect network performance under realistic workloads.



The objective of this project was not tool usage, but to develop engineering intuition around how network protocols behave under congestion, mixed traffic, and wireless impairments, and how QoS mechanisms mitigate these effects.



Scenarios Studied

OSPF-Routed IP Backbone (Wired)



Multi-router IP backbone using OSPF



Constrained core and edge link capacities to induce congestion



Mixed traffic:



Latency-sensitive voice (UDP bursty)



High-throughput video (UDP)



Elastic TCP traffic



Wireless Multi-Subnet Networks



Multiple wireless subnetworks interconnected via routers



TCP and UDP traffic flows across subnet boundaries



Experiments conducted with and without wireless fading



Bottleneck router analysis under varying traffic rates



QoS \& Protocol Mechanisms Evaluated



Traffic classification and marking



DSCP-based classification of traffic classes



Queueing \& scheduling disciplines



FIFO (DropTail)



Priority Queuing (PQ)



Round Robin (RR)



Weighted Round Robin (WRR)



Traffic conditioning



Token-bucket policing and shaping



Transport protocols



TCP vs UDP performance comparison



Wireless MAC behavior



IEEE 802.11 RTS/CTS/ACK exchanges



Retransmissions and contention effects



Network-layer behavior



IP fragmentation and reassembly



Routing-induced bottlenecks



Key Observations



FIFO scheduling leads to severe degradation of latency-sensitive traffic under congestion.



Priority Queuing minimizes delay for real-time flows but can starve lower-priority traffic.



Round Robin improves fairness but does not adequately protect latency-sensitive flows.



Weighted Round Robin provides the best balance between fairness and latency control.



Token-bucket policing/shaping is essential to enforce traffic contracts and prevent burst-induced congestion.



Wireless fading significantly increases UDP delay and packet loss, with cascading effects at higher layers.



Physical- and MAC-layer impairments directly influence transport-layer throughput and stability, demonstrating strong cross-layer coupling.



Validation Methodology



Packet counters collected across protocol layers



Measurement of:



End-to-end delay



Throughput



Packet loss



Queue occupancy



Analysis of RTS/CTS/ACK exchanges and retransmission behavior



Correlation of fragmentation and reassembly effects with congestion levels



Comparative evaluation across QoS configurations and traffic mixes



Notes on QualNet Artifacts



QualNet was used as a licensed, GUI-based network simulator.

Due to licensing and tooling constraints, scenario configuration files are not included.

The repository contains the complete experiment reports, documenting topology design, traffic models, metrics collected, and detailed analysis of results.



Tools \& Techniques



Simulators: OMNeT++ (INET), QualNet



Routing: OSPF



QoS: DSCP, FIFO, PQ, RR, WRR, token-bucket policing/shaping



Protocols: TCP, UDP, IEEE 802.11



Analysis: Cross-layer performance evaluation, congestion and fairness analysis

