// SPDX-License-Identifier: MIT

pragma solidity ^0.8.39;
import "../src/Calculator.sol";
import "forge-std/Test.sol";

contract CalculatorTest is Test {
    Calculator calculator;
    uint256 public result = 100;
    address public admin = vm.addr(1);
    address public nonAdmin = vm.addr(2);

    function setUp() public {
        // Setup code for the test environment
        calculator = new Calculator(result, admin);
    }

    function testCanNotDeployWithZeroAdmin() public {
        vm.expectRevert("Admin cannot be zero address");
        new Calculator(result, address(0));
    }

    function testResult() public view {
        uint256 result_ = calculator.result();
        // Test to check if the initial result is set correctly
        assert(result_ == result);
    }

    function testAddition() public {
        uint256 a = 10;
        uint256 b = 20;
        uint256 expectedResult = a + b;

        uint256 result_ = calculator.add(a, b);
        assert(result_ == expectedResult);
    }

    function testSubtraction() public {
        uint256 a = 30;
        uint256 b = 10;
        uint256 expectedResult = a - b;

        uint256 result_ = calculator.subtract(a, b);
        assert(result_ == expectedResult);
    }

    function testCanNotSubtractIfResultIsNegative() public {
        vm.expectRevert("Subtraction would result in negative value");
        calculator.subtract(10, 30);
    }

    function testMultiplication() public {
        uint256 a = 5;
        uint256 b = 4;
        uint256 expectedResult = a * b;

        uint256 result_ = calculator.multiply(a, b);
        assert(result_ == expectedResult);
    }

    function testCanNotMultiplyLargeNumbers() public {
        uint256 a = type(uint256).max;
        uint256 b = 2;

        vm.expectRevert();
        calculator.multiply(a, b);
    }

    function testDivisionFailIfNotAdmin() public {
        uint256 a = 20;
        uint256 b = 4;

        // Impersonate the admin address to call the divide function
        vm.startPrank(nonAdmin);
        vm.expectRevert();
        calculator.divide(a, b);
        vm.stopPrank();
    }

    function testDivision() public {
        uint256 a = 20;
        uint256 b = 4;
        uint256 expectedResult = a / b;

        // Impersonate the admin address to call the divide function
        vm.startPrank(admin);
        uint256 result_ = calculator.divide(a, b);
        vm.stopPrank();

        assert(result_ == expectedResult);
    }

    function testCanNotDivideByZero() public {
        uint256 a = 20;
        uint256 b = 0;

        // Impersonate the admin address to call the divide function
        vm.startPrank(admin);
        calculator.divide(a, b);
        vm.stopPrank();
    }

    function testCanNotDivideIfAddressDefault() public {
        uint256 a = 20;
        uint256 b = 4;

        vm.expectRevert();
        calculator.divide(a, b);
    }

    // Unit tests = given inputs
    // Fuzzing tests = random inputs
    function testFuzzingDivision(uint256 a_, uint256 b_) public {
        vm.startPrank(admin);
        calculator.divide(a_, b_);
        vm.stopPrank();
    }
}
