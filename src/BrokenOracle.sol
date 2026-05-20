// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IPriceFeed {
    function latestAnswer() external view returns (int256);
}

contract BrokenOracle {
    IPriceFeed public priceFeed;
    uint256 public feeRate = 30;

    constructor(address _priceFeed) {
        priceFeed = IPriceFeed(_priceFeed);
    }

    function getPrice() public view returns (uint256) {
        int256 price = priceFeed.latestAnswer();
        return uint256(price);
    }

    function calculateFee(uint256 amount) public view returns (uint256) {
        return (amount / 10000) * feeRate;
    }

    function getValueInUSD(uint256 ethAmount) external view returns (uint256) {
        return ethAmount * getPrice() / 1e18;
    }
}
