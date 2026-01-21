// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SimpleStorage {
    int private _value; // private state variable

    // Event to log changes
    event ValueChanged(int newValue);

    // Constructor to initialize the value
    constructor() {
        _value = 0;
    }

    // Getter function for the private variable
    function getValue() public view returns (int) {
        return _value;
    }

    // Function to increase value by 1
    function increment() public {
        _value += 1;
        emit ValueChanged(_value);
    }

    // Function to decrease value by 1
    function decrement() public {
        _value -= 1;
        emit ValueChanged(_value);
    }
}
