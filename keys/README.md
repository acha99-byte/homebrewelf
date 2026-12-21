# verification keys

public cryptographic keys used to sign commits tags and releases for homebrewelf

## gpg keys

- ed25519 primary
  - key id `96FAD336236E4512`
  - fingerprint `8DA389A423B73E91C466D4C396FAD336236E4512`
  - uid ali `<achami7899@gmail.com>`
  - file `gpg-ed25519-96FAD336236E4512.asc`

- rsa 4096 legacy
  - key id `422F9A5600E42BB1`
  - fingerprint `6F326E75FE0FEDE6FFC07793422F9A5600E42BB1`
  - uid cham hi `<achami7899@gmail.com>`
  - file `gpg-rsa4096-422F9A5600E42BB1.asc`

### importing and verifying

```sh
gpg --import keys/gpg-ed25519-96FAD336236E4512.asc
git verify-commit HEAD
```

### ssh keys

any pub files in this directory are public ssh keys not private
