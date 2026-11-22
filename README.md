# Omnibus Software

[![Build Status](https://badge.buildkite.com/e07e55eb2f281ec50dbd0f2bdbf8da4a2f246b864bffd17dfb.svg)](https://buildkite.com/chef-oss/chef-omnibus-software-main-verify)

**Umbrella Project**: [Chef Foundation](https://github.com/chef/chef-oss-practices/blob/main/projects/chef-foundation.md)

**Project State**: [Active](https://github.com/chef/chef-oss-practices/blob/main/repo-management/repo-states.md#active)

**Issues [Response Time Maximum](https://github.com/chef/chef-oss-practices/blob/main/repo-management/repo-states.md)**: 14 days

**Pull Request [Response Time Maximum](https://github.com/chef/chef-oss-practices/blob/main/repo-management/repo-states.md)**: 14 days

This repository contains shared software descriptions, for use by any [Omnibus](https://github.com/chef/omnibus) project that needs them.

This project is managed by the CHEF Release Engineering team. For more information on the Release Engineering team's contribution, triage, and release process, please consult the [CHEF Release Engineering OSS Management Guide](https://docs.google.com/a/opscode.com/document/d/1oJB0vZb_3bl7_ZU2YMDBkMFdL-EWplW1BJv_FXTUOzg/edit).

This Aerobase fork pins its development/test bundle to Omnibus 9.0.24, matching
the Aerobase package builders.

## Using Your Own Software Definitions

This repository is the collection of Chef Software's software definitions. We like that others get utility out of them, but they are not meant to be comprehensive collection of all software on the planet. For more information, please read [Omnibus, a look forward](https://blog.chef.io/omnibus-a-look-forward) on the Chef blog.

For more information on writing your own software definitions, please see [the Omnibus README](https://github.com/chef/omnibus#sharing-software-definitions).

## Versioning

This repository is versioned and tagged using the `YY.MM.BUILD` to allow folks to be able to access the state of the software definition at a specific point in time. We do however encourage folks to pull in the latest whenever possible.

## Contributing

For information on contributing to this project please see our [Contributing Documentation](https://github.com/chef/chef/blob/main/CONTRIBUTING.md)

### Run Linux Tests in Docker

In the Aerobase workspace, use `make test-software` from the workspace root.
It uses a working local bundle or an existing Aerobase build image (by default
`aerobase-build:centos-arm64` or `centos-amd64` for the host architecture).
Override with `SOFTWARE_TEST_RUNNER=local|docker` and `SOFTWARE_TEST_IMAGE`.
The container path uses the image's installed bundle, mounts current source
read-only, disables networking and removes the disposable container on exit.
It does not build packages, install gems or operate installed services.
Catalog validation loads every definition and tests Delivery CLI's deferred
revision lookup; full platform builds remain separate.

For a standalone checkout with Gemfile dependencies installed, use
`bundle exec rake test`. The generic upstream CI setup below installs its own
dependencies and also supports the optional style suite.

Run `.expeditor/run_linux_tests.sh rake` in the ruby image of your choice.

```
docker run -it --rm -v $PWD:/src -w /src ruby:2.7-buster .expeditor/run_linux_tests.sh rake
```

### Testing On Ubuntu 18.04 via Docker

#### Interactive Testing

If you want to enter an interactive shell in a dockerized omnibus build environment on Ubuntu 18.04 you can run the following command.

```
docker-compose run --rm -e SOFTWARE=<SOFTWARE> -e VERSION=<VERSION> builder

# Example
docker-compose run --rm -e SOFTWARE=go -e VERSION=1.17.6 builder
```

Now you should be in a shell in the container ready to explore, modify or build. The omnibus-software repository will be mounted inside the container which makes it easy to edit code with your editor and test it in the container.

You can start the build by running the following command in your shell.

```
bundle exec omnibus build test
```

Omnibus git caching is enabled for the build so you can rerun the build command and it will use the cache for any software that was already successfully built. This can save a lot of time when troubleshooting software that has dependencies on other software that builds fine.

The following command will clean the omnibus project and purge the packages and caches.

```
bundle exec omnibus clean test --purge
```

The container will automatically be destroyed when you exit it without requiring any further cleanup.

#### Non-Interactive Testing

If you only want to run a build without an interactive shell you can set the `CI` environment variable as you see in the following command.

```
docker-compose run --rm -e SOFTWARE=<SOFTWARE> -e VERSION=<VERSION> -e CI=true builder
```

The container will automatically be destroyed when you exit it without requiring any further cleanup.

## License & Copyright

- Copyright:: Copyright (c) 2012-2021 Chef Software, Inc.
- License:: Apache License, Version 2.0

```text
Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
```

<!-- EGM_BLUEPRINT_START: AUTO-GENERATED BY egm-bootstrap. PUT HUMAN NOTES ABOVE THIS LINE -->
## Overview

Shared Omnibus software definitions, Ruby catalog helpers and internal source-mirror tooling used by package builds.
## Interface

- `Rakefile` exposes test, style, list, fetch, fetch_all and test_build; default runs style and test. `omnibus-software.gemspec` requires Omnibus >= 9.0.0.
- [config](./config/README.md) — Directory boundary for patches, software.
- [lib](./lib/README.md) — Ruby entry point for loading and fetching software definitions.
- [scripts](./scripts/README.md) — Internal source-mirror maintenance.
## Invariants

- `config/software/ncurses.rb:build` gates these patches by platform/version; patch filenames and strip levels must match that caller. These are patch fragments, not standalone C/C++ headers.
- `omnibus-software.rb:for_each_software` loads config/software/*.rb with a sample project; verify! loads DSL definitions, not full builds.
- `internal_sources.rb:validate_checksum!` compares response headers in sha256, md5, sha1 priority; unknown checksum type raises. It does not locally hash downloaded bytes.
## Side Effects

- When applied by ncurses.rb, patches modify the extracted upstream build tree; patch files themselves perform no runtime I/O.
- `omnibus-software.rb:fetch_software` changes Omnibus cache directory, disables S3 caching, enables debug logging and downloads sources; list/verify! print output; definition loading reads files and changes local_software_dirs.
- `internal_sources.rb:maybe_upload` issues HTTPS HEAD requests, invokes wget and curl, writes temporary files and uploads to ARTIFACTORY_REPO_URL using ARTIFACTORY_PASSWORD. Do not use the upload CLI as a read-only validation command.
## Verification

From the workspace root: `make test-software` selects a local bundle or existing build image. From this repository with the Gemfile dependencies installed: `bundle exec rake test` runs `test/verify.rb` to load all definitions and check deferred revision resolution; `bundle exec rake style` checks Ruby style. Full platform builds are separate and execute the build side effects above.

<!-- EGM_BLUEPRINT_END -->
