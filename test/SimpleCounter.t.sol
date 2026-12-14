// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {SimpleCounter} from "../src/SimpleCounter.sol";

// Forge cheatcodes ka minimal interface, taake project ko koi external
// dependency (forge-std) na chahiye aur `forge test` seedha chal jaye.
interface Vm {
    function prank(address) external;
}

contract SimpleCounterTest {
    Vm constant vm = Vm(0x7109709ECfa91a80626fF3989D68f67F5b1DD12D);

    SimpleCounter counter;
    address stranger = address(0xBEEF);

    function setUp() public {
        // Test contract khud deploy karta hai, is liye owner yehi hai.
        counter = new SimpleCounter();
    }

    /// Successful call: increment number barhata hai.
    function testIncrementSucceeds() public {
        require(counter.number() == 0, "shuru mein number 0 hona chahiye");
        counter.increment();
        require(counter.number() == 1, "increment ke baad number 1 hona chahiye");
        counter.increment();
        require(counter.number() == 2, "dusre increment ke baad number 2 hona chahiye");
    }

    /// Successful call: decrement number ghatata hai.
    function testDecrementSucceeds() public {
        counter.setNumber(5);
        counter.decrement();
        require(counter.number() == 4, "decrement ke baad number 4 hona chahiye");
    }

    /// Revert wala call: zero par decrement revert hona chahiye.
    function testDecrementAtZeroReverts() public {
        require(counter.number() == 0, "number 0 hona chahiye");
        try counter.decrement() {
            revert("decrement zero par revert hona chahiye tha");
        } catch {
            // Expected: CannotGoBelowZero revert.
        }
        require(counter.number() == 0, "revert ke baad number 0 hi rehna chahiye");
    }

    /// Revert wala call: owner ke ilawa koi setNumber kare to revert.
    function testSetNumberByNonOwnerReverts() public {
        vm.prank(stranger);
        try counter.setNumber(99) {
            revert("non-owner ka setNumber revert hona chahiye tha");
        } catch {
            // Expected: NotOwner revert.
        }
        require(counter.number() == 0, "revert ke baad number change nahi hona chahiye");
    }

    /// Owner setNumber kar sakta hai.
    function testOwnerCanSetNumber() public {
        counter.setNumber(42);
        require(counter.number() == 42, "owner ke setNumber ke baad number 42 hona chahiye");
    }
}
