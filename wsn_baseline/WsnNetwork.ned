// This is the CORRECT NED file, based on the one you provided from the rpl-example.
// It uses RplRouter, not WirelessHost.
import inet.common.scenario.ScenarioManager;
import inet.physicallayer.unitdisk.UnitDiskRadioMedium;
import inet.physicallayer.contract.packetlevel.IRadioMedium;
import inet.visualizer.contract.IIntegratedVisualizer;
import rpl.RplRouter; // from omnetpp-rpl
import inet.networklayer.configurator.ipv6.Ipv6FlatNetworkConfigurator;

import inet.node.inet.INetworkNode;

network WsnNetwork
{
    parameters:
        int numNodes; // This will be for the "host" nodes
        int numSinks = default(1);
        string nodeType = default("rpl.RplRouter"); 
        @display("bgb=600,600");
    submodules:
        visualizer: <default("IntegratedCanvasVisualizer")> like IIntegratedVisualizer if hasVisualizer() {
            @display("p=50,50");
        }
        radioMedium: <default("UnitDiskRadioMedium")> like IRadioMedium {
            @display("p=50,150");
        }
        configurator: Ipv6FlatNetworkConfigurator {
            @display("p=50,250");
        }
        
        // sink[0] will be the root,  we can choose the node type for baseline and EKF Simulations
        sink[numSinks]: <nodeType> like INetworkNode {
            @display("p=300,150");
        }
        // host[] will be the nodes sending data
        host[numNodes]: <nodeType> like INetworkNode {
            @display("p=300,400");
        }

    connections allowunconnected:
        // No connections here - it's a wireless ad-hoc network
}
