# frozen_string_literal: true

require 'bundler/setup'
require 'bundler/gem_tasks'
require 'rspec/core/rake_task'
require 'rubocop/rake_task'

RSpec::Core::RakeTask.new(:spec)
RuboCop::RakeTask.new(:rubocop)

desc 'Refresh the Sidehop model catalog'
task :models do
  require 'dotenv/load'
  require_relative 'lib/ruby_llm/providers/sidehop'

  RubyLLM.configure do |config|
    config.sidehop_api_key = ENV.fetch('SIDEHOP_API_KEY', nil)
    config.sidehop_api_base = ENV.fetch('SIDEHOP_API_BASE', 'https://api.sidehop.com/v1')
  end

  provider = RubyLLM::Provider.resolve!(:sidehop).new(RubyLLM.config)
  models = provider.list_models
  abort 'Sidehop returned no models' if models.empty?

  RubyLLM::Models.new(models).save_to_json(File.expand_path('models.json', __dir__))
end

task default: %i[rubocop spec]
