// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import "forge-std/Script.sol";
import "../src/Registry.sol";

contract DeployRegistry is Script {
    function run() external {      
           
        // Iniciar la transmisión (firma de transacciones)
        vm.startBroadcast();

        // Instanciar y desplegar el contrato
        Registry registry = new Registry(
            0x0000000000000000000000000000000000000001, // token
            0x0000000000000000000000000000000000000002, // escrow
            0x0000000000000000000000000000000000000003  // voting
        );

        vm.stopBroadcast();

        console.log("Contrato Registry desplegado en:", address(registry));
    }
}