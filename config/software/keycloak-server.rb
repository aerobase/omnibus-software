# Copyright:: Copyright (c) 2015.
# License:: Apache License, Version 2.0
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

name "keycloak-server"

default_version "26.8.4"
skip_transitive_dependency_licensing true

version "23.0.6" do
  source md5: "e4448370729753d82a480c8c58073786"
end

version "23.0.7" do
  source md5: "6ac7d0f3b06ec7e95601cc8d3fc095fb"
end

version "26.5.4" do
  source md5: "3af4abfb4da6988c3410db02140f0ec4"
end

version "26.5.7" do
  source md5: "8823ac964a0f962bd95ec4cbf097cdaa"
end

version "26.6.2" do
  source md5: "295ea6df55568701374206cfd8dba8b5"
end

version "26.6.3" do
  source md5: "dc15a92414b231641937456809632a31"
end

version "26.6.4" do
  source md5: "4dcaa06331010ef9fd9221b989f52084"
end

version "26.7.3" do
  source md5: "03ec7f67f7adbe04b609935542e23354"
end

version "26.7.4" do
  source md5: "28348737d5a5751c4d68a35e9fc8598e"
end

version "26.7.5" do
  source md5: "8f0fb6b641f5163d64a344b7af52988b"
end

version "26.8.2" do
  source md5: "e1be0d6582b1839b467dcd23642ea748"
end

version "26.8.3" do
  source md5: "a888371b24f1a956f43d18776ea7cc97"
end

version "26.8.4" do
  source md5: "47f3c1b62d643c075659f9afe4bb6f83"
end

source url: "https://github.com/keycloak/keycloak/releases/download/#{version}/keycloak-#{version}.tar.gz"

build do
  command "mkdir -p #{install_dir}/embedded/apps/keycloak-server/keycloak"
  sync "#{project_dir}/keycloak-#{version}/", "#{install_dir}/embedded/apps/keycloak-server/keycloak"

  command "mkdir -p #{install_dir}/embedded/apps/keycloak-server/keycloak/cli/"
end
