# frozen_string_literal: true

module RubyLLM
  module Providers
    class Sidehop < Provider
      # Reads Sidehop's model list, which carries prices, context windows and
      # capabilities next to the standard OpenAI fields.
      module Models
        CHAT_ENDPOINT = '/v1/chat/completions'

        module_function

        def models_url
          'models'
        end

        def parse_list_models_response(response, slug)
          chat_models = Array(response.body['data']).select { |model| model['endpoint'] == CHAT_ENDPOINT }

          chat_models.map do |model|
            Model.new(
              id: model['id'],
              name: model['id'],
              provider: slug,
              created_at: model['created'] ? Time.at(model['created']) : nil,
              context_window: model['context_length'],
              modalities: { input: ['text'], output: ['text'] },
              capabilities: capabilities_from(model),
              pricing: pricing_from(model),
              metadata: { object: model['object'], owned_by: model['owned_by'] }
            )
          end
        end

        def capabilities_from(model)
          capabilities = []
          capabilities << 'streaming' if model.dig('capabilities', 'streaming')
          capabilities << 'function_calling' if model.dig('capabilities', 'tool_calls')
          capabilities << 'structured_output' if Array(model['supported_parameters']).include?('response_format')
          capabilities
        end

        def pricing_from(model)
          pricing = model['pricing'] || {}
          standard = {
            input_per_million: pricing['input'],
            output_per_million: pricing['output'],
            cache_read_input_per_million: pricing['cached_input']
          }.compact

          { text_tokens: { standard: standard } }
        end
      end
    end
  end
end
