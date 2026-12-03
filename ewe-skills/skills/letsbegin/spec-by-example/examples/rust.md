# Rust example

Use this shape for the executable specification in Rust.

## The interface

```rust
pub trait OwnerService {
    fn establish_owner(
        &mut self,
        address: OwnerAddress,
        secret: SetupSecret,
    ) -> Result<OwnershipEstablished, OwnerError>;

    fn verify_address(
        &mut self,
        token: SetupToken,
    ) -> Result<AddressVerified, OwnerError>;

    fn read_owner(&self) -> OwnerView;
}
```

## The specification

```rust
pub struct OwnershipSpec<D: OwnerService> {
    driver: D,
}

impl<D: OwnerService> OwnershipSpec<D> {
    pub fn new(driver: D) -> Self {
        Self { driver }
    }

    pub fn run(&mut self) {
        self.ownership_never_has_two_owners();
        self.establish_owner_rejects_second_owner();
        self.establish_owner_rejects_bad_secret();
    }

    pub fn establish_owner_rejects_second_owner(&mut self) {
        self.driver
            .establish_owner(
                OwnerAddress::new("lee@example.com"),
                SetupSecret::new(SETUP_SECRET),
            )
            .unwrap();

        let result = self.driver.establish_owner(
            OwnerAddress::new("jo@example.com"),
            SetupSecret::new(SETUP_SECRET),
        );

        assert_eq!(result, Err(OwnerError::OwnerExists));
        assert_eq!(self.driver.read_owner().email, "lee@example.com");
    }
}
```

The other scenarios follow the same shape.

`run` stops at the first panic. The tests below run every case.

## One test for each driver and scenario

Invoke this macro inside `#[cfg(test)] mod tests`.

```rust
macro_rules! ownership_spec_tests {
    ($module:ident, $driver:expr) => {
        mod $module {
            use super::*;

            #[test]
            fn ownership_never_has_two_owners() {
                let mut spec = OwnershipSpec::new($driver);
                spec.ownership_never_has_two_owners();
            }

            #[test]
            fn establish_owner_rejects_second_owner() {
                let mut spec = OwnershipSpec::new($driver);
                spec.establish_owner_rejects_second_owner();
            }

            #[test]
            fn establish_owner_rejects_bad_secret() {
                let mut spec = OwnershipSpec::new($driver);
                spec.establish_owner_rejects_bad_secret();
            }
        }
    };
}

ownership_spec_tests!(entity, EntityOwnerDriver::new());
ownership_spec_tests!(http, HttpOwnerDriver::new(BASE_URL));
ownership_spec_tests!(rpc, RpcOwnerDriver::new(CHANNEL));
ownership_spec_tests!(page, PageOwnerDriver::new(PAGE));
```

`cargo test` runs 12 cases: 4 drivers × 3 scenarios.
Each case creates a fresh driver.
