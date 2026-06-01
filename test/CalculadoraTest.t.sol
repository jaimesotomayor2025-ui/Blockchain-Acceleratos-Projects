// Licencia
// SPDX-License-Identifier: LGPL-3.0-only

// Version solidity
pragma solidity ^0.8.20;

import 'forge-std/Test.sol';
import '../src/Calculadora.sol';

// Contract 

contract CalculadoraTest is Test{
    Calculadora calculadora;
    uint256 public firstResultado = 100;
    address public admin = vm.addr(1); //comando para crear una direccion de prueba

    function setUp () public{

        calculadora = new Calculadora (firstResultado, admin);
    }

    //Unit Test
    function testCheckFirstResultado () public view {
        uint256 firstResultado_ = calculadora.resultado();
        assert(firstResultado_ == firstResultado);

    }




}

