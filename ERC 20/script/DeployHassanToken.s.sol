
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";
import {HassanToken} from "../src/HassanToken.sol";

contract DeployHassanToken is Script {

    function run() public {

        vm.startBroadcast();

        HassanToken token = new HassanToken();

        vm.stopBroadcast();
    }
}
