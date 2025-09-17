// SPDX-License-Identifier: MIT

// Fund
//Withdraw

pragma solidity ^0.8.24;
import {Script, console} from "forge-std/Script.sol";
import {DevOpsTools} from "foundry-devops/src/DevOpsTools.sol";
import {FundMe} from "../src/FundMe.sol";

contract FundMeFundeMe is Script {
    uint256 sendvalue = 0.1 ether;

    function fundMe(address mostRecentDeployed) public {
        vm.startBroadcast();
        FundMe(payable(mostRecentDeployed)).fund{value: sendvalue}();
        vm.stopBroadcast();
        console.log("Funded FundMe contract with %s", sendvalue);
    }

    function run() external {
        address mostRecentDeployed = DevOpsTools.get_most_recent_deployment(
            "FundMe",
            block.chainid
        );
        fundMe(mostRecentDeployed);
    }
}
contract fundMeWithdraw is Script {
    function withdrawFundme(address mostRecentDeployed) public {
        vm.startBroadcast();
        FundMe(payable(mostRecentDeployed)).withdraw();
        vm.stopBroadcast();
        console.log("Withdrew from FundMe contract");
    }

    function run() external {
        address mostRecentDeployed = DevOpsTools.get_most_recent_deployment(
            "FundMe",
            block.chainid
        );
        withdrawFundme(mostRecentDeployed);
    }
}
