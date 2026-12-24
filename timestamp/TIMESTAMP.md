# RFC 3161 timestamps

`SHA256SUMS` lists the SHA-256 hash of every file in this repository except the files in
this `timestamp/` folder. It was made with

```sh
git ls-files | grep -v '^timestamp/' | LC_ALL=C sort | tr '\n' '\0' | xargs -0 shasum -a 256 > timestamp/SHA256SUMS
```

The time-stamping authority FreeTSA (https://freetsa.org) signed the SHA-256 hash of
`SHA256SUMS`. Only this hash was sent; no file content left the machine.

## Current version (v4)

This token covers the current files, including `main.pdf`.

- SHA-256 of `SHA256SUMS`: `f490d7006d1f7941eafda3d322edbe31da58f087a5cd3b1bcff949a632010419`
- Time in the token: **24 Dec 2026, 01:05:07.101 GMT** (accuracy ±500 ms)
- Serial number: `0x0B166661`, policy `tsa_policy1`, status Granted

## Earlier versions (v3, v2, v1)

The folders `v3/`, `v2/` and `v1/` keep the earlier tokens, for earlier versions of the same
files.

- **v3**: SHA-256 of `v3/SHA256SUMS` `d4543074a6bd24db7c898498aa231ab7d082fc883ceb6b281e8c5a9a1768b864`;
  time **24 Dec 2026, 00:58:35.953 GMT**; serial `0x0B165AAC`. It covers the files of commit
  `f58bc1a`. v4 differs from it only in one sentence of `novelty.md` (on k = 1 in
  Hayata–Tsushima); `main.pdf` and `main.tex` are the same.
- **v2**: SHA-256 of `v2/SHA256SUMS` `ae8b9a1dba9bd776a1641d83d1bee0e55165a198ac5dc7eacce9fb99dcf65456`;
  time **24 Dec 2026, 00:44:30.839 GMT**; serial `0x0B164702`. It covers the files of commit
  `19a7207`. In v3 the paragraphs on Hayata–Tsushima and Chen state more precisely what was
  read.
- **v1**: SHA-256 of `v1/SHA256SUMS` `79b3d85bc2fff47f077959261837cb3cb25f94cde76d4780a5ef42af3864d8b2`;
  time **24 Dec 2026, 00:39:18.602 GMT**; serial `0x0B1640BE`. It covers the files of commit
  `29fb737`. In that version page 1 had a status box instead of the declaration on the use of AI.

## Files

| File | Content |
|---|---|
| `SHA256SUMS` | hashes of all files covered |
| `SHA256SUMS.tsq` | the request (`openssl ts -query -data SHA256SUMS -no_nonce -sha256 -cert`) |
| `SHA256SUMS.tsr` | the signed timestamp token returned by FreeTSA |
| `tsa.crt` | FreeTSA's signing certificate, from https://freetsa.org/files/tsa.crt |
| `cacert.pem` | FreeTSA's root certificate, from https://freetsa.org/files/cacert.pem |
| `v3/`, `v2/`, `v1/` | the same five files for the earlier versions |

## How to verify

From the repository root:

```sh
# 1. The files have not changed since the timestamp:
shasum -a 256 -c timestamp/SHA256SUMS

# 2. The token is a valid FreeTSA signature over SHA256SUMS:
cd timestamp
openssl ts -verify -data SHA256SUMS -in SHA256SUMS.tsr -CAfile cacert.pem -untrusted tsa.crt

# 3. Show the time and the hashed value inside the token:
openssl ts -reply -in SHA256SUMS.tsr -text
```

Step 2 should print `Verification: OK`. It was run on 24 Dec 2026 with OpenSSL 4.1.0 and gave
`Verification: OK` for v4, v3, v2 and v1. A warning that `tsa.crt` "is not a CA cert" is
expected, because it is the signing certificate, not a CA.

To check an earlier version, check out the commit in which its token was the current one,
then run the same three steps there:

- v3: `git checkout f58bc1a`
- v2: `git checkout 19a7207`
- v1: `git checkout 8036f77` (this commit only added the token to the files of `29fb737`)

Return with `git checkout main`.

It is better not to rely on the certificate copies kept here. Download `tsa.crt` and
`cacert.pem` from FreeTSA yourself and compare them. SHA-256 fingerprints of the copies here:

- `tsa.crt`: `32:E8:41:A9:5C:C1:16:41:01:FF:DE:41:29:8E:F2:FC:75:C1:C4:37:2E:F0:95:E8:8A:6B:BD:47:DF:B1:91:FC`
- `cacert.pem`: `A6:37:9E:7C:EC:C0:5F:AA:3C:BF:07:60:13:D7:45:E3:27:BB:BA:A3:8C:0B:9A:F2:24:69:D4:70:1D:18:AA:BC`

The timestamps show that these exact files existed by the times above. They say nothing about
whether the mathematics is correct.
