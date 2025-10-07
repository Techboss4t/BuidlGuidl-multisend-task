// script/Deploy.s.sol
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import "forge-std/Script.sol";
import "../contracts/Multisend.sol";

contract DeployScript is Script {
    function run() external {
        vm.startBroadcast();
        
        Multisend multisend = new Multisend();
        console.log("Multisend deployed to:", address(multisend));
        
        vm.stopBroadcast();
    }
}