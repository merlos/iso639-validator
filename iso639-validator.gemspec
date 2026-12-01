# frozen_string_literal: true

lib = File.expand_path("lib", __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require "iso639/validator/version"

Gem::Specification.new do |spec|
  spec.name          = "iso639-validator"
  spec.version       = Iso639::Validator::VERSION
  spec.authors       = ["merlos"]
  spec.email         = ["jmmerlos@merlos.org"]
  spec.summary       = "Validates values against ISO 639 language data"
  spec.description   = "Validates alpha-2 codes, alpha-3 codes, French names, and English names"
  spec.homepage      = "https://github.com/merlos/iso639-validator"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.2"

  spec.files         = `git ls-files -z`.split("\x0")
  spec.executables   = spec.files.grep(%r{^bin/}) { |f| File.basename(f) }
  spec.test_files    = spec.files.grep(%r{^(test|spec|features)/})
  spec.require_paths = ["lib"]

  spec.add_dependency "activemodel", "~> 8.1"
  spec.add_dependency "iso-639", "~> 0.3.8"

  spec.add_development_dependency "bundler", "~> 4.1"
  spec.add_development_dependency "minitest", "~> 6.1"
  spec.add_development_dependency "rake", "~> 13.4"
end
