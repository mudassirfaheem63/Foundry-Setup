// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {SimpleCounter} from "../src/SimpleCounter.sol";

// Forge broadcast cheatcodes ka minimal interface (forge-std ki
// dependency ke baghair deploy script chalane ke liye).
interface Vm {
    function startBroadcast() external;
    function stopBroadcast() external;
}

contract DeploySimpleCounter {
    Vm constant vm = Vm(0x7109709ECfa91a80626fF3989D68f67F5b1DD12D);

    function run() public returns (address counter) {
        vm.startBroadcast();
        SimpleCounter simpleCounter = new SimpleCounter();
        vm.stopBroadcast();
        return address(simpleCounter);
    }
}
