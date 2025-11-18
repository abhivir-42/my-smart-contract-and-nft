// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.17;

import "./interfaces/IERC20.sol";

contract ERC20 is IERC20Metadata {
    string private _name;
    string private _symbol;
    address private _minter;

    uint256 private _totalSupply;

    mapping(address => uint256) private _balances;
    mapping(address => mapping(address => uint256)) private _allowances;

    constructor (string memory tokenName, string memory tokenSymbol) {
        _name = tokenName;
        _symbol = tokenSymbol;
        _minter = msg.sender; // set the minter to the msg.sender
    }

    function name() external view returns (string memory) {
        return _name;
    }

    function symbol() external view returns (string memory) {
        return _symbol;
    }

    function decimals() external pure returns (uint8) {
        return 18;
    }

    function totalSupply() external view returns (uint256) {
        return _totalSupply;
    }

    function balanceOf(address account) external view returns (uint256) {
        return _balances[account];
    }

    function transfer(address to, uint256 amount) external returns (bool) {
        require(_balances[msg.sender] >= amount, "insufficient balance"); // check if the msg.sender has enough balance to transfer the amount
        _balances[msg.sender] -= amount;
        _balances[to] += amount;
        emit Transfer(msg.sender, to, amount); // emit Transfer event for the transfer of the tokens from the msg.sender to the to address
        return true;
    }

    function allowance(address owner, address spender)
        external
        view
        returns (uint256)
    {
        return _allowances[owner][spender];
    }

    function approve(address spender, uint256 amount) external returns (bool) {
        _allowances[msg.sender][spender] = amount;
        emit Approval(msg.sender, spender, amount); // emit Approval event for the approval of the tokens to the spender
        return true;
    }

    function transferFrom(
        address from,
        address to,
        uint256 amount
    ) external returns (bool) {
        require(_allowances[from][msg.sender] >= amount, "insufficient allowance"); // check if the from address has enough allowance to transfer the amount
        require(_balances[from] >= amount, "insufficient balance"); // check if the from address has enough balance to transfer the amount
        _allowances[from][msg.sender] -= amount;
        _balances[from] -= amount;
        _balances[to] += amount;
        emit Transfer(from, to, amount); // emit Transfer event for the transfer of the tokens from the from address to the to address
        return true;
    }

    function mint(address to, uint256 amount) external {
        require(msg.sender == _minter, "only minter can mint"); // check if the msg.sender is the minter
        _totalSupply += amount;
        _balances[to] += amount;
        emit Transfer(address(0), to, amount); // emit Transfer event for the minting of the tokens to the to address
    }
}
