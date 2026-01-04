package rpl;

// Use AdhocHost because RplRouter uses it
import inet.node.inet.AdhocHost; 
import rpl.rpl.EkfRpl; // Import our new module
import rpl.TrickleTimer; // Need to re-import this for the trickle timer submodule

// We extend AdhocHost directly to replicate RplRouter's structure
// but with our custom EkfRpl module.
module EkfRplRouter extends AdhocHost
{
    parameters:
        @display("i=device/pocketpc_s");
        // Forwarding must be enabled
        // ipv6.forwarding = true;// We will ensure forwarding is enabled in omnetpp.ini
    
    submodules:
        // Define the RPL module using our new type
        rpl: EkfRpl {
            @display("p=825,226");
        }
        // We must also include the TrickleTimer, just like RplRouter does
        trickleTimer: TrickleTimer {
            @display("p=946.57495,225.22499");
        }

    connections:
        // Re-establish the internal connections that RplRouter makes
        rpl.ipOut --> tn.in++;
        rpl.ipIn <-- tn.out++;
        rpl.ttModule <--> trickleTimer.rpModule;
}