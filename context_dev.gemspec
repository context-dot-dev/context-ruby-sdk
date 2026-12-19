# frozen_string_literal: true

require_relative "lib/context_dev/version"

Gem::Specification.new do |s|
  s.name = "context.dev"
  s.version = ContextDev::VERSION
  s.license = "MIT"
  s.summary = "Ruby library to access the Context Dev API"
  s.authors = ["Context Dev"]
  s.email = "hello@context.dev"
  s.homepage = "https://gemdocs.org/gems/context.dev"
  s.metadata["homepage_uri"] = s.homepage
  s.metadata["source_code_uri"] = "https://github.com/context-dot-dev/context-ruby-sdk"
  s.metadata["rubygems_mfa_required"] = true.to_s
  s.required_ruby_version = ">= 3.2.0"

  s.files = Dir[
    "lib/**/*.rb",
    "rbi/**/*.rbi",
    "sig/**/*.rbs",
    "manifest.yaml",
    "LICENSE",
    "SECURITY.md",
    "CHANGELOG.md",
    ".ignore"
  ]
  s.extra_rdoc_files = ["README.md"]
  s.add_dependency "cgi"
  s.add_dependency "connection_pool"
end
