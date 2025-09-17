// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/FundMe.sol";
import {HelperConfig} from "../src/HelperConfig.s.sol";

contract DeployFundMe is Script {
    function run() external returns (FundMe) {
        HelperConfig helperConfig = new HelperConfig();
        address eithpriceFeed = helperConfig.activeNetworkConfig();

        vm.startBroadcast(); // يبدأ عملية النشر
        FundMe fundMe = new FundMe(eithpriceFeed); // ينشر عقد FundMe
        vm.stopBroadcast(); // يوقف عملية النشر

        return fundMe; // يعيد عنوان العقد المنشور}
    }
}
