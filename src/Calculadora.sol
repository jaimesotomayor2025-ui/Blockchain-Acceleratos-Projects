// Licencia
// SPDX-License-Identifier: LGPL-3.0-only

// Version solidity
pragma solidity ^0.8.20;

// Contrato

contract Calculadora {
    //Variables
    uint256 public resultado;
    address public admin;
    
    //Events
    event Plus(uint256 firstNumber_, uint256 secondNumber_, uint256 resultado_);
    event Minus(uint256 firstNumber_, uint256 secondNumber_, uint256 resultado_);
    event Multiply(uint256 firstNumber_, uint256 secondNumber_, uint256 resultado_);
    event Divide(uint256 firstNumber_, uint256 secondNumber_, uint256 resultado_);
    constructor (uint256 firstResultado_, address admin_) {
        resultado = firstResultado_;
        admin = admin_;
    }

    //Modifiers
    modifier onlyAdmin() {
        require(msg.sender == admin, "Not allowed");
        _;
    }
    //External Functions
    //Addition
    function Addition (uint256 firstNumber_, uint256 secondNumber_) external returns (uint256 resultado_) {
        resultado_ = firstNumber_ + secondNumber_;
        resultado = resultado_;

        emit Plus(firstNumber_, secondNumber_, resultado_);
    }

    //Subtraction
    function Subtraction (uint256 firstNumber_, uint256 secondNumber_) external returns (uint256 resultado_) {
        resultado_ = firstNumber_ - secondNumber_;
        resultado = resultado_;

        emit Minus(firstNumber_, secondNumber_, resultado_);
    }

    //Multiplication
    function Multiplication (uint256 firstNumber_, uint256 secondNumber_) external returns (uint256 resultado_) {
        resultado_ = firstNumber_ * secondNumber_;
        resultado = resultado_;

        emit Multiply(firstNumber_, secondNumber_, resultado_);
    }
    //Division
    function Division (uint256 firstNumber_, uint256 secondNumber_) external onlyAdmin returns (uint256 resultado_) {
        if (secondNumber_ == 0) return 0; //esto evitaría el error de dividir entre 0
        resultado_ = firstNumber_ / secondNumber_;
        resultado = resultado_;

        emit Divide(firstNumber_, secondNumber_, resultado_);

    }
}