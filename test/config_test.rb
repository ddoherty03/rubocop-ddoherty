# frozen_string_literal: true

require 'bundler/setup'
require 'tmpdir'
require 'open3'
require 'yaml'
require 'erb'

root = File.expand_path('..', __dir__)
spec = Gem::Specification.load(File.join(root, 'rubocop-ddoherty.gemspec'))
raise 'Shopify dependency reintroduced' if spec.dependencies.any? { |dep| dep.name == 'rubocop-shopify' }
%w[config/default.yml config/vendor/shopify.yml config/vendor/shopify-LICENSE.md].each do |file|
  raise "Missing packaged file: #{file}" unless spec.files.include?(file)
end

Dir.mktmpdir('ddoherty-config') do |dir|
  File.write(File.join(dir, '.rubocop.yml'), <<~YAML)
    inherit_gem:
      rubocop-ddoherty: config/default.yml
  YAML
  File.write(File.join(dir, 'example.rb'), "# frozen_string_literal: true\n\nputs 'hello'\n")
  stdout, stderr, status = Open3.capture3('bundle', 'exec', 'rubocop', '--cache', 'false', '--format', 'simple', chdir: dir)
  raise "RuboCop failed:\n#{stdout}\n#{stderr}" unless status.success?
  raise "Unexpected configuration warning:\n#{stderr}" unless stderr.empty?

  stdout, stderr, status = Open3.capture3('bundle', 'exec', 'rubocop', '--show-cops', 'Lint/CopDirectiveSyntax', chdir: dir)
  raise "Cannot inspect directive cop: #{stderr}" unless status.success? && stderr.empty?
  config = YAML.safe_load(stdout)
  raise 'Directive cop behavior changed' unless config.fetch('Lint/CopDirectiveSyntax').fetch('Enabled') == false
end
puts 'Configuration inheritance, warning, directive cop, and packaging checks passed.'
