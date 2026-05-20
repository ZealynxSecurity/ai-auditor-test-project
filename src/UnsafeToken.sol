// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract UnsafeToken {
    string public name = "Unsafe Token";
    string public symbol = "UNSAFE";
    uint8 public decimals = 18;
    uint256 public totalSupply;
    mapping(address => uint256) public balanceOf;
    mapping(address => mapping(address => uint256)) public allowance;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    function mint(address to, uint256 amount) external {
        totalSupply += amount;
        balanceOf[to] += amount;
        emit Transfer(address(0), to, amount);
    }

    // BUG 5: No slippage protection on swap-like function
    // Anyone can call with any minOut, including 0
    function swapForETH(uint256 tokenAmount, uint256 minOut) external {
        require(balanceOf[msg.sender] >= tokenAmount, "Insufficient balance");
        balanceOf[msg.sender] -= tokenAmount;
        totalSupply -= tokenAmount;

        // Missing: require(minOut > 0, "Slippage too high")
        // Missing: deadline parameter
        uint256 ethOut = tokenAmount / 1000; // simplified pricing

        (bool success, ) = msg.sender.call{value: ethOut}("");
        require(success, "ETH transfer failed");

        emit Transfer(msg.sender, address(0), tokenAmount);
    }

    function transfer(address to, uint256 amount) external returns (bool) {
        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;
        emit Transfer(msg.sender, to, amount);
        return true;
    }

    function approve(address spender, uint256 amount) external returns (bool) {
        allowance[msg.sender][spender] = amount;
        emit Approval(msg.sender, spender, amount);
        return true;
    }

    receive() external payable {}
}
