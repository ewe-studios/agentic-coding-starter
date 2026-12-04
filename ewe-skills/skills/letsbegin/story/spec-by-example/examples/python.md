# Python example

Use this shape for the executable specification in Python.

## The interfaces

```python
from __future__ import annotations

from typing import Protocol


class OwnerService(Protocol):
    def establish_owner(
        self,
        address: OwnerAddress,
        secret: SetupSecret,
    ) -> OwnershipEstablished: ...

    def verify_address(self, token: SetupToken) -> AddressVerified: ...

    def read_owner(self) -> OwnerView: ...


class OwnerProtocol(OwnerService, Protocol):
    def is_signed_in(self, actor: Actor) -> bool: ...

    def sent_mail(self) -> list[SetupMail]: ...
```

## Test data

```python
from dataclasses import dataclass
from enum import Enum
from itertools import count

_ALIASES = count(1)


@dataclass(frozen=True)
class SetupMail:
    recipient: str


class Actor(Enum):
    LEE = "lee"
    JO = "jo"


class Alias:
    """A unique value for this run."""

    def __init__(self, name: str) -> None:
        self._value = f"{name}-{next(_ALIASES):04d}"

    def email(self, domain: str) -> str:
        return f"{self._value}@{domain}"

    def secret(self) -> str:
        return f"{self._value}-secret"
```

## The DSL

```python
class OwnershipDsl:
    def __init__(self, protocol_driver: OwnerProtocol) -> None:
        self.protocol_driver = protocol_driver
        alias = Alias("owner")
        self.first_owner = alias.email("example.test")
        self.second_owner = alias.email("second.example.test")
        self.secret = alias.secret()
        self.result = None

    def given_i_established_ownership(self) -> None:
        self.protocol_driver.establish_owner(
            OwnerAddress(self.first_owner),
            SetupSecret(self.secret),
        )

    def when_another_person_claims_ownership(self) -> None:
        try:
            self.protocol_driver.establish_owner(
                OwnerAddress(self.second_owner),
                SetupSecret(self.secret),
            )
        except OwnerExists as error:
            self.result = error

    def then_the_platform_keeps_the_first_owner(self) -> None:
        assert isinstance(self.result, OwnerExists)
        assert self.protocol_driver.read_owner().email == self.first_owner
```

## The specification

The scenario calls the DSL. It never calls the protocol driver directly.

```python
class OwnershipSpec:
    """The executable specification for the ownership feature."""

    def scenarios(self):
        return [self.establish_owner_rejects_second_owner]

    def establish_owner_rejects_second_owner(
        self, protocol_driver: OwnerProtocol
    ) -> None:
        dsl = OwnershipDsl(protocol_driver)
        dsl.given_i_established_ownership()
        dsl.when_another_person_claims_ownership()
        dsl.then_the_platform_keeps_the_first_owner()
```

The other scenarios follow the same shape.

## One pytest case for each protocol driver and scenario

```python
SPEC = OwnershipSpec()

DRIVERS = [
    pytest.param(lambda: EntityOwnerProtocolDriver(), id="entity"),
    pytest.param(lambda: HttpOwnerProtocolDriver(BASE_URL), id="http"),
    pytest.param(lambda: RpcOwnerProtocolDriver(CHANNEL), id="rpc"),
    pytest.param(lambda: PageOwnerProtocolDriver(PAGE), id="page"),
]


@pytest.mark.parametrize("make_driver", DRIVERS)
@pytest.mark.parametrize("scenario", SPEC.scenarios(), ids=lambda s: s.__name__)
def test_ownership(make_driver, scenario):
    scenario(make_driver())
```

pytest runs one case for every protocol driver and scenario.
Each case creates a fresh protocol driver.
