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
    address public randomUser = vm.addr(2); //crear una direccion de prueba para un usuario aleatorio

    function setUp () public{

        calculadora = new Calculadora (firstResultado, admin);
    }

    //Unit Test
    function testCheckFirstResultado () public view {
        uint256 firstResultado_ = calculadora.resultado();
        assert(firstResultado_ == firstResultado);

    }

    function testAddition() public {
        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 5;
        uint256 resultado_ = calculadora.Addition(firstNumber_, secondNumber_);
        assert(resultado_ == firstNumber_ + secondNumber_);

    }

    function testSubtraction () public {
        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 5;
        uint256 resultado_ = calculadora.Subtraction(firstNumber_, secondNumber_);
        assert(resultado_ == firstNumber_ - secondNumber_);
    }

    function testMultiplication () public {
        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 5;
        uint256 resultado_ = calculadora.Multiplication(firstNumber_, secondNumber_);
        assert(resultado_ == firstNumber_ * secondNumber_);
    }

    function testCanNotMultiply2LargeNumbers () public { //Prueba para esperar un error con vm.expectRevert() en caso de que el resultado de la multiplicacion sea mayor al uint256
        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 115792089237316195423570985008687907853269984665640564039457584007913129639934; //uint256 = 0 a 2^256 - 1
        vm.expectRevert(); 
        calculadora.Multiplication(firstNumber_, secondNumber_); //aquí no lleva uint256 resultado_ porque la variable no se usa en el test, solo se espera que la función genere un error 
    }

    function testIfNotAdminCanNotDivide () public {
        vm.startPrank(randomUser); //aprueba uso de carteras que no tenemos sus private keys. A partir de aquí usa random user
        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 2;
        vm.expectRevert(); //esperamos que esta linea de codigo genere un error porque random user no es admin
        calculadora.Division(firstNumber_, secondNumber_); //esperamos que esta linea de codigo genere un error porque random user no es admin
        vm.stopPrank(); //termina de usar random user y vuelve a usar la cuenta admin

    }

    function testAdminCanCallDivisionCorrectly () public { 
        vm.startPrank(admin); //ahora vamos a impersonar al admin para probar que si puede llamar a la función de división correctamente
        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 2;
        calculadora.Division(firstNumber_, secondNumber_);
        vm.stopPrank(); 
    }

    function testDefaultCanNotCallDivisionCorrectly () public { //usaremos wallet por defecto de foundry que no es admin para revertir la transacción
        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 2;
        console.log(msg.sender); //imprime la wallet por defecto de foundry
        vm.expectRevert();
        calculadora.Division(firstNumber_, secondNumber_);
        vm.stopPrank(); 
    }

    function testDefaultExecutesCorrectly () public {
        vm.startPrank(admin);
        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 2;
        uint256 resultado_ = calculadora.Division(firstNumber_, secondNumber_);
        assert(resultado_ == firstNumber_ / secondNumber_);
        vm.stopPrank();
    }

    function testCanNotDivideByZero () public {
        vm.startPrank(admin);
        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 0;
        vm.expectRevert(); //esperamos que esta linea de codigo genere un revert porque no se puede dividir entre 0
        calculadora.Division(firstNumber_, secondNumber_);
        vm.stopPrank();

    }

    //Unit test es una herramienta que funciona con inputs 
    //Fuzzing Test es una herramienta avanzada que funciona con random inputs 

    //Fuzzing Test

    function testFuzzingDivision (uint256 firstNumber_, uint256 secondNumber_) public {
        vm.startPrank(admin);
        calculadora.Division(firstNumber_, secondNumber_);
        vm.stopPrank();

    }

}        



