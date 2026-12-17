#
# Copyright 2014 Chef Software, Inc.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

name "file-tail"
default_version "1.2.0"

license "Apache License, Version 2.0"
# The license text from the installed gem, copied into project_dir by the
# build below. The GitHub page URL failed to download in every package build,
# and Omnibus then only warns and ships no text.
license_file "COPYING"
skip_transitive_dependency_licensing true

dependency "ruby"
dependency "rubygems"

build do
  env = with_standard_compiler_flags(with_embedded_path)

  gem "install file-tail" \
      " --version '#{version}'" \
      " --bindir '#{install_dir}/embedded/bin'" \
      "  --no-document", env: env

  # Omnibus collects license_file paths relative to project_dir right after
  # this build (a component restored from the cache keeps its LICENSES/).
  copy "#{install_dir}/embedded/lib/ruby/gems/*/gems/file-tail-#{version}/COPYING", "#{project_dir}/COPYING"
end
