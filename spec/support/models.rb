# frozen_string_literal: true

PROVIDER = :sidehop
CHAT_MODELS = [
  { provider: PROVIDER, model: 'glm-5.3' },
  { provider: PROVIDER, model: 'deepseek-v4.1-flash-1214-uncensored' }
].freeze
TOOL_MODELS = CHAT_MODELS
STRUCTURED_OUTPUT_MODELS = CHAT_MODELS

def each_model(models)
  models.each { |model_info| yield model_info[:provider], model_info[:model] }
end
