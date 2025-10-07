// script/DeployMultisend.s.sol
pragma solidity ^0.8.17;

import "forge-std/Script.sol";
import "../contracts/Multisend.sol";

contract DeployMultisend is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        Multisend multiSend = new Multisend();

        vm.stopBroadcast();

        console2.log("Multisend deployed at:", address(multiSend));
    }
}
