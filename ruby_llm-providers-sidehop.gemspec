# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name = 'ruby_llm-providers-sidehop'
  spec.version = '0.1.0'
  spec.authors = ['Sidehop']

  spec.summary = 'RubyLLM provider for Sidehop, uncensored models included.'
  spec.description = 'Adds Sidehop, an OpenAI-compatible API for open and uncensored models, to RubyLLM.'
  spec.homepage = 'https://github.com/SidehopAI/ruby_llm-providers-sidehop'
  spec.license = 'MIT'
  spec.required_ruby_version = '>= 3.2'

  spec.metadata['homepage_uri'] = spec.homepage
  spec.metadata['source_code_uri'] = spec.homepage
  spec.metadata['changelog_uri'] = "#{spec.homepage}/releases"
  spec.metadata['bug_tracker_uri'] = "#{spec.homepage}/issues"
  spec.metadata['rubygems_mfa_required'] = 'true'

  spec.files = Dir.glob('lib/**/*') + %w[models.json LICENSE README.md]
  spec.require_paths = ['lib']

  spec.add_dependency 'ruby_llm', '>= 2.3'
end
