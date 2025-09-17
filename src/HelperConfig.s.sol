// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script} from "forge-std/Script.sol";
import {MockV3Aggregator} from "../test/mocks/MockV3Aggregator.sol";
import {Vm} from "forge-std/Vm.sol";

contract HelperConfig {
    struct NetworkConfig {
        address priceFeed;
    }
    NetworkConfig public activeNetworkConfig;

    // Vm cheatcode declaration for Foundry scripts
    Vm private constant vm =
        Vm(address(uint160(uint256(keccak256("hevm cheat code")))));

    constructor() {
        if (block.chainid == 11155111) {
            activeNetworkConfig = getSepoliaEthConfig();
        } else {
            activeNetworkConfig = getSepoliaEthConfig();
        }
    }

    function getSepoliaEthConfig() public pure returns (NetworkConfig memory) {
        NetworkConfig memory sepoliaConfig = NetworkConfig({
            priceFeed: 0x694AA1769357215DE4FAC081bf1f309aDC325306
        });
        return sepoliaConfig;
    }

    function getOrCreateAnvilEthConfig() public returns (NetworkConfig memory) {
        if (activeNetworkConfig.priceFeed != address(0)) {
            return activeNetworkConfig;
        }
        MockV3Aggregator mockPriceFeed = new MockV3Aggregator(8, 2000e8);

        NetworkConfig memory availConfig = NetworkConfig({
            priceFeed: address(mockPriceFeed)
        });
        return availConfig;
    }
}
