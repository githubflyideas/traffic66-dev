# traffic66-verify

Key tests of [traffic66](https://github.com/githubflyideas/traffic66), kept private.
`overlay/` holds them at the paths they have in the public repository.

    ./verify.sh /path/to/traffic66

copies the public checkout to a temporary directory, lays `overlay/` over it
and runs these tests there. Run it before a release; there is no CI here, so
it costs no Actions minutes.

Ordinary tests, fuzz tests and the helpers both sides share
(`shared_helpers_test.go`) stay in the public repository, where its free CI
runs them. A test moved here must not be added back there.
