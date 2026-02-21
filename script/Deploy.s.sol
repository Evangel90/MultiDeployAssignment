// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script} from "../lib/forge-std/src/Script.sol";
import {ERC20} from "../src/ERC20.sol";
import {SMS} from "../src/SMS.sol";
import {Todo} from "../src/Todo.sol";
import {SaveEther} from "../src/SaveEther.sol";
import {SaveAsset} from "../src/SaveAsset.sol";
 

contract DeployScript is Script {
        ERC20 public token;
        SMS public sms;
        Todo public todo;
        SaveEther public saveEther;
        SaveAsset public saveAsset;

    function run() public {
        vm.startBroadcast();

        token = new ERC20();
        sms = new SMS(address(token), msg.sender);
        todo = new Todo();
        saveEther = new SaveEther();
        saveAsset = new SaveAsset(address(token));

        vm.stopBroadcast();
    }
}
