// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title SimpleCounter — Assignment 08 (Foundry development, testing, deployment)
/// @notice Chhota sa counter contract jis par Foundry ka poora workflow
///         practice hota hai: forge build, forge test (success + revert),
///         Anvil par local deploy, Cast se state parhna, phir Sepolia deploy.
contract SimpleCounter {
    address public owner;
    uint256 public number;

    event NumberChanged(uint256 newNumber);
    event Incremented(uint256 newNumber);
    event Decremented(uint256 newNumber);

    error NotOwner();
    error CannotGoBelowZero();

    constructor() {
        owner = msg.sender;
        number = 0;
    }

    modifier onlyOwner() {
        if (msg.sender != owner) revert NotOwner();
        _;
    }

    /// @notice Number ko 1 barhao. Koi bhi call kar sakta hai.
    function increment() public {
        number += 1;
        emit Incremented(number);
    }

    /// @notice Number ko 1 ghatao. Zero par ho to revert — yehi
    ///         assignment ka "call that should revert" wala hissa hai.
    function decrement() public {
        if (number == 0) revert CannotGoBelowZero();
        number -= 1;
        emit Decremented(number);
    }

    /// @notice Number seedha set karo. Sirf owner kar sakta hai,
    ///         dusra koi kare to NotOwner revert.
    function setNumber(uint256 newNumber) public onlyOwner {
        number = newNumber;
        emit NumberChanged(newNumber);
    }
}
