// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface IPriceFeed {
    function latestAnswer() external view returns (int256);
}

contract BrokenOracle {
    IPriceFeed public priceFeed;
    uint256 public feeRate = 30; // 0.3%

    constructor(address _priceFeed) {
        priceFeed = IPriceFeed(_priceFeed);
    }

    // BUG 3: Uses spot price without staleness check
    // No check for updatedAt, answeredInRound, or price > 0
    function getPrice() public view returns (uint256) {
        int256 price = priceFeed.latestAnswer();
        return uint256(price); // Also unsafe cast: negative price becomes huge number
    }

    // BUG 4: Division before multiplication causes precision loss
    function calculateFee(uint256 amount) public view returns (uint256) {
        // Should be: amount * feeRate / 10000
        // But does: (amount / 10000) * feeRate = precision loss for small amounts
        return (amount / 10000) * feeRate;
    }

    function getValueInUSD(uint256 ethAmount) external view returns (uint256) {
        return ethAmount * getPrice() / 1e18;
    }
}
