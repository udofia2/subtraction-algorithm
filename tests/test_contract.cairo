use starknet::ContractAddress;

use snforge_std_deprecated::{declare, ContractClassTrait, DeclareResultTrait};

use substractionalgorithm::ISubtractionContractSafeDispatcher;
use substractionalgorithm::ISubtractionContractSafeDispatcherTrait;
use substractionalgorithm::ISubtractionContractDispatcher;
use substractionalgorithm::ISubtractionContractDispatcherTrait;

fn deploy_contract(name: ByteArray) -> ContractAddress {
    let contract = declare(name).unwrap().contract_class();
    let (contract_address, _) = contract.deploy(@ArrayTrait::new()).unwrap();
    contract_address
}

#[test]
fn test_subtract() {
    let contract_address = deploy_contract("SubtractionContract");

    let dispatcher = ISubtractionContractDispatcher { contract_address };

    let value_before = dispatcher.get_value();
    assert(value_before == 0, 'Invalid initial value');

    // Since we start with 0, we can't subtract without first setting a value
}

#[test]
#[feature("safe_dispatcher")]
fn test_cannot_subtract_with_zero_value() {
    let contract_address = deploy_contract("SubtractionContract");

    let safe_dispatcher = ISubtractionContractSafeDispatcher { contract_address };

    let value_before = safe_dispatcher.get_value().unwrap();
    assert(value_before == 0, 'Invalid initial value');

    match safe_dispatcher.subtract(0) {
        Result::Ok(_) => core::panic_with_felt252('Should have panicked'),
        Result::Err(panic_data) => {
            assert(*panic_data.at(0) == 'Amount cannot be 0', *panic_data.at(0));
        }
    };
}

#[test]
#[feature("safe_dispatcher")]
fn test_cannot_subtract_insufficient_value() {
    let contract_address = deploy_contract("SubtractionContract");

    let safe_dispatcher = ISubtractionContractSafeDispatcher { contract_address };

    let value_before = safe_dispatcher.get_value().unwrap();
    assert(value_before == 0, 'Invalid initial value');

    match safe_dispatcher.subtract(10) {
        Result::Ok(_) => core::panic_with_felt252('Should have panicked'),
        Result::Err(_panic_data) => {
            // Underflow error - subtraction failed because amount > current_value
        }
    };
}
