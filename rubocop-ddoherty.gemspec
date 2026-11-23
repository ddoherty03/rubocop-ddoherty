Gem::Specification.new do |s|
  # Load version constant from lib without loading any heavy deps.
  require_relative 'lib/rubocop/ddoherty/version'

  s.name          = 'rubocop-ddoherty'
  s.version       = RuboCop::Ddoherty::VERSION
  s.summary       = 'Shared RuboCop config for my projects'
  s.description   = 'Centralized RuboCop configuration to be reused via inherit_gem.'
  s.authors       = ['Daniel E. Doherty']
  s.email         = ['ded@ddoherty.net']
  s.homepage      = 'https://github.com/yourname/rubocop-ddoherty'
  s.license       = 'MIT'
  s.require_paths = ['lib']

  # include config files, lib, README, LICENSE
  s.files = Dir['lib/**/*', 'config/**/*', 'README.org', 'LICENSE.txt', 'rubocop-ddoherty.gemspec']

  # IMPORTANT: declare the RuboCop plugin gems as runtime dependencies so
  # consuming projects automatically get them when they install this gem.
  # Runtime dependencies: ensure consumers get the plugins automatically.
  # Use conservative constraints that allow minor/patch updates but avoid
  # pulling an incompatible major.
  s.add_runtime_dependency 'rubocop-performance', '~> 1.0'
  s.add_runtime_dependency 'rubocop-rake',        '>= 0.7'
  s.add_runtime_dependency 'rubocop-rspec',       '~> 3.0'
  # Keep the RuboCop 1.x bound previously supplied by rubocop-shopify.
  s.add_runtime_dependency 'rubocop',             '~> 1.62'
end
