// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import "forge-std/Script.sol";
import "../src/TryDeploy.sol";

contract DeployTry is Script {
    function run() external {
        
        vm.startBroadcast();

        TryDeploy try = new TryDeploy();

        vm.stopBroadcast();
        console.log("SimpleStorage desplegado en:", address(store));
    }
}
