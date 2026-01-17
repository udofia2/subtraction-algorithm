/// Interface for subtraction operations.
#[starknet::interface]
pub trait ISubtractionContract<TContractState> {
    
    fn subtract(ref self: TContractState, amount: felt252);
    
    fn get_value(self: @TContractState) -> felt252;
}

/// Contract implementing basic subtraction algorithm.
#[starknet::contract]
mod SubtractionContract {
    use starknet::storage::{StoragePointerReadAccess, StoragePointerWriteAccess};

    #[storage]
    struct Storage {
        value: felt252,
    }

    #[abi(embed_v0)]
    impl SubtractionContractImpl of super::ISubtractionContract<ContractState> {
        fn subtract(ref self: ContractState, amount: felt252) {
            assert(amount != 0, 'Amount cannot be 0');
            let current_value = self.value.read();
            // Check for underflow: if current_value is 0, we can't subtract any non-zero amount
            if current_value == 0 {
                core::panic_with_felt252('Insufficient value');
            };
            
            let result = current_value - amount;
            self.value.write(result);
        }

        fn get_value(self: @ContractState) -> felt252 {
            self.value.read()
        }
    }
}
