
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {HassanToken} from "../src/HassanToken.sol";

contract HassanTokenTest is Test {

    HassanToken token;

    address wallet2 = address(0x123);
    address wallet3 = address(0x456);

    function setUp() public {
        token = new HassanToken();
    }

    function testInitialSupply() public {
        assertEq(token.totalSupply(), 1000 * 10**18);
        assertEq(token.balanceOf(address(this)), 1000 * 10**18);
    }

    function testTransfer() public {
        token.transfer(wallet2, 100 * 10**18);

        assertEq(token.balanceOf(wallet2), 100 * 10**18);
    }

    function testApproveAndTransferFrom() public {
        token.approve(wallet3, 50 * 10**18);

        vm.prank(wallet3);

        token.transferFrom(address(this), wallet2, 30 * 10**18);

        assertEq(token.balanceOf(wallet2), 30 * 10**18);
        assertEq(token.allowance(address(this), wallet3), 20 * 10**18);
    }
}
