// SPDX-License-Identifier: MIT

pragma solidity ^0.8.39;

contract Calculator {
    // Variables
    uint256 public result;
    address public admin;

    // Events
    event Addition(uint256 a_, uint256 indexed b_, uint256 result_);
    event Subtraction(uint256 a_, uint256 indexed b_, uint256 result_);
    event Multiplication(uint256 a_, uint256 indexed b_, uint256 result_);
    event Division(uint256 a_, uint256 indexed b_, uint256 result_);

    // Modifiers
    modifier onlyAdmin() {
        require(msg.sender == admin, "Only admin can perform this action");
        _;
    }

    constructor(uint256 initialValue_, address admin_) {
        require(admin_ != address(0), "Admin cannot be zero address");
        result = initialValue_;
        admin = admin_;
    }

    function add(uint256 a_, uint256 b_) external returns (uint256 result_) {
        result_ = a_ + b_;
        result = result_;
        emit Addition(a_, b_, result_);
    }

    function subtract(
        uint256 a_,
        uint256 b_
    ) external returns (uint256 result_) {
        require(b_ <= a_, "Subtraction would result in negative value");
        result_ = a_ - b_;
        result = result_;
        emit Subtraction(a_, b_, result_);
    }

    function multiply(
        uint256 a_,
        uint256 b_
    ) external returns (uint256 result_) {
        result_ = a_ * b_;
        result = result_;
        emit Multiplication(a_, b_, result_);
    }

    function divide(
        uint256 a_,
        uint256 b_
    ) external onlyAdmin returns (uint256 result_) {
        if (b_ == 0) return 0;
        result_ = a_ / b_;
        result = result_;
        emit Division(a_, b_, result_);
    }
}
