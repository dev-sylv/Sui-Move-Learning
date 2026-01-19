// Design and implement a simple calculator smart contract that supports basic arithmetic operations (addition, subtraction, multiplication, and division). The contract should handle invalid operations such as division by zero and expose public functions that can be called by external users.
module sui_calulator::Calculator {
    use sui::tx_context::{TxContext, TxContextHolder};
    use sui::error::Error;

    struct Calculator has key {
        value: u64,
    }

    public fun new(ctx: &mut TxContext): Calculator {
        Calculator { value: 0 }
    }

    public fun add(calc: &mut Calculator, a: u64, b: u64) {
        calc.value = a + b;
    }

    public fun subtract(calc: &mut Calculator, a: u64, b: u64) {
        calc.value = a - b;
    }

    public fun multiply(calc: &mut Calculator, a: u64, b: u64) {
        calc.value = a * b;
    }

    public fun divide(calc: &mut Calculator, a: u64, b: u64): Result<u64, Error> {
        if (b == 0) {
            return Err(Error::new(1, "Division by zero is not allowed"));
        }
        calc.value = a / b;
        Ok(calc.value)
    }

    public fun get_value(calc: &Calculator): u64 {
        calc.value
    }
}