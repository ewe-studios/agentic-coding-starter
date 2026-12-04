# Python example

Use this shape for the executable specification in Python.

## The interface

```python
from typing import Protocol


class OwnerService(Protocol):
    def establish_owner(
        self,
        address: OwnerAddress,
        secret: SetupSecret,
    ) -> OwnershipEstablished: ...

    def verify_address(self, token: SetupToken) -> AddressVerified: ...

    def read_owner(self) -> OwnerView: ...
```

## The specification

```python
import pytest


class OwnershipSpec:
    """The executable specification for the ownership feature."""

    def run(self, protocol_driver: OwnerService) -> None:
        for scenario in self.scenarios():
            scenario(protocol_driver)

    def scenarios(self):
        return [
            self.ownership_never_has_two_owners,
            self.establish_owner_rejects_second_owner,
            self.establish_owner_rejects_bad_secret,
        ]

    def establish_owner_rejects_second_owner(self, protocol_driver: OwnerService) -> None:
        protocol_driver.establish_owner(OwnerAddress("lee@example.com"), SetupSecret(SETUP_SECRET))
        with pytest.raises(OwnerExists):
            protocol_driver.establish_owner(OwnerAddress("jo@example.com"), SetupSecret(SETUP_SECRET))
        assert protocol_driver.read_owner().email == "lee@example.com"
```

The other scenarios follow the same shape.

`run` stops at the first error. The pytest cases below run every case.

## One pytest case for each protocol driver and scenario

```python
SPEC = OwnershipSpec()

DRIVERS = [
    pytest.param(lambda: EntityOwnerDriver(), id="entity"),
    pytest.param(lambda: HttpOwnerDriver(BASE_URL), id="http"),
    pytest.param(lambda: RpcOwnerDriver(CHANNEL), id="rpc"),
    pytest.param(lambda: PageOwnerDriver(PAGE), id="page"),
]

@pytest.mark.parametrize("make_driver", DRIVERS)
@pytest.mark.parametrize("scenario", SPEC.scenarios(), ids=lambda s: s.__name__)
def test_ownership(make_driver, scenario):
    scenario(make_driver())
```

pytest runs 12 cases: 4 protocol drivers × 3 scenarios.
Each case creates a fresh protocol driver.
