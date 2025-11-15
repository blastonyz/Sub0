// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract TryDeploy {
    uint256 public stored;

    function set(uint256 _value) external {
        stored = _value;
    }

    function get() external view returns (uint256) {
        return stored;
    }
}
