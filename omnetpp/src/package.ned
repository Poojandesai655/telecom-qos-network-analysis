package final_sim;

@license(LGPL);
package LabNetworkQueueing;

import inet.networklayer.configurator.ipv4.Ipv4NetworkConfigurator;
import inet.common.misc.ThruputMeteringChannel;
import inet.node.ethernet.Eth100M;
import inet.node.inet.Router;
import inet.node.inet.StandardHost;

network LabNetworkQueueing
{
    parameters:
        double edgeDatarate @unit("bps");
        double coreDatarate @unit("bps");
        @display("bgb=930.16,812.38");

    types:
        channel edgeline extends ned.DatarateChannel
        {
            datarate = edgeDatarate;
            delay = 2ms;
        }
        channel coreline extends ned.DatarateChannel
        {
            datarate = coreDatarate;
            delay = 2ms;
        }

    submodules:
        configurator: Ipv4NetworkConfigurator {
            @display("p=81.6,62.016");
        }

        H1: StandardHost {
            @display("p=50,300");
            gates:
                ethg[2];  // allow two Ethernet connections (e.g., to R1)
        }

        H2: StandardHost {
            @display("p=853.15,545.11");
            gates:
                ethg[2];  // allow two Ethernet connections (e.g., from R7)
        }

        R1: Router {
            @display("p=184.22,276.33");
            gates:
                ethg[2];  // increased from ethg[1] to ethg[2] for host + router link
        }

        R2: Router {
            @display("p=486.22,332.2");
        }

        R3: Router {
            @display("p=108.72,410.72");
        }

        R4: Router {
            @display("p=498.30,457.53");
        }

        R5: Router {
            @display("p=626.65,351.83");
        }

        R6: Router {
            @display("p=341.26,563.23");
        }

        R7: Router {
            @display("p=751.98,424.31");
            gates:
                ethg[2];  // increased from ethg[1] to ethg[2] for host + router link
        }

        R8: Router {
            @display("p=206.87,141.94");
        }

        R9: Router {
            @display("p=530.01,228.01");
        }

        R10: Router {
            @display("p=720.27,188.75");
        }

    connections allowunconnected:
        // Host-to-edge router links (Fast Ethernet links)
        H1.ethg[0] <--> Eth100M <--> R1.ethg[0];
        H2.ethg[0] <--> Eth100M <--> R7.ethg[0];

        // Point-to-point links between routers 
        // (using edgeline for edge links and coreline for core links)
        R1.pppg++ <--> edgeline <--> R2.pppg++;
        R1.pppg++ <--> edgeline <--> R3.pppg++;
        R2.pppg++ <--> coreline <--> R3.pppg++;
        R2.pppg++ <--> coreline <--> R4.pppg++;
        R3.pppg++ <--> coreline <--> R6.pppg++;
        R4.pppg++ <--> edgeline <--> R5.pppg++;
        R4.pppg++ <--> edgeline <--> R6.pppg++;
        R5.pppg++ <--> coreline <--> R7.pppg++;
        R6.pppg++ <--> edgeline <--> R7.pppg++;

        // Additional links involving R8, R9, R10 to form a 10-router topology:
        R2.pppg++ <--> coreline <--> R8.pppg++;
        R8.pppg++ <--> coreline <--> R9.pppg++;
        R9.pppg++ <--> coreline <--> R10.pppg++;
        R10.pppg++ <--> coreline <--> R7.pppg++;
        R1.pppg++ <--> edgeline <--> R8.pppg++;
}
