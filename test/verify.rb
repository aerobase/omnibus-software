# Run with the package builder's existing bundle; no additional test gems needed.
require_relative "../lib/omnibus-software"

expected = ENV["AEROBASE_EXPECTED_OMNIBUS_VERSION"]
abort "Expected Omnibus #{expected}, got #{Omnibus::VERSION}" if expected && Omnibus::VERSION != expected

OmnibusSoftware.verify!
puts "\nLoaded #{Dir[OmnibusSoftware.root.join("config/software/*.rb")].size} software definitions with Omnibus #{Omnibus::VERSION}."

# Loading the catalog must not query GitHub. At build time, the resolved SHA
# must still reach cargo. Use the real Omnibus command queue with fake I/O.
original_resolver = Omnibus::Fetcher.method(:resolve_version)
resolved = []
executed = []
begin
  Omnibus::Fetcher.define_singleton_method(:resolve_version) do |version, source|
    resolved << [version, source]
    "fixture-git-sha"
  end
  software = OmnibusSoftware.send(:load_software, "delivery-cli")
  raise "Delivery CLI resolves its revision while loading" unless resolved.empty?

  builder = software.builder
  commands = builder.send(:build_commands)
  resolve = commands.find { |command| command.description == "Resolve Delivery CLI revision" }
  cargo = commands.find { |command| command.description.include?("cargo build") }
  raise "Revision must be resolved before cargo runs" unless resolve && cargo && commands.index(resolve) < commands.index(cargo)

  builder.define_singleton_method(:shellout!) do |command, **options|
    executed << [command, options]
  end
  resolve.run(builder)
  cargo.run(builder)
  raise "Unexpected revision lookup" unless resolved == [[software.version, software.source]]

  env = executed.fetch(0).fetch(1).fetch(:env)
  raise "Cargo did not receive the resolved SHA" unless env["DELIV_CLI_GIT_SHA"] == "fixture-git-sha"
  raise "Cargo did not receive the software version" unless env["DELIV_CLI_VERSION"] == software.version

  puts "Delivery CLI deferred revision checks passed (5 assertions; external commands stubbed)."
ensure
  Omnibus::Fetcher.define_singleton_method(:resolve_version, original_resolver)
end
