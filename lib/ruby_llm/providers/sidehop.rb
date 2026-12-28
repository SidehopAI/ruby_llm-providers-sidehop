# frozen_string_literal: true

require 'ruby_llm'
require_relative 'sidehop/models'

module RubyLLM
  module Providers
    # Sidehop API integration.
    class Sidehop < Provider
      # Sidehop's dialect of the Chat Completions API.
      class ChatCompletions < Protocols::ChatCompletions
        include Sidehop::Models
      end

      protocol :chat_completions, ChatCompletions

      def api_base
        @config.sidehop_api_base || 'https://api.sidehop.com/v1'
      end

      def headers
        { 'Authorization' => "Bearer #{@config.sidehop_api_key}" }
      end

      class << self
        def configuration_options
          %i[sidehop_api_key sidehop_api_base]
        end

        def configuration_requirements
          %i[sidehop_api_key]
        end
      end
    end
  end
end

RubyLLM::Provider.register :sidehop, RubyLLM::Providers::Sidehop,
                           models: File.expand_path('../../../models.json', __dir__)
