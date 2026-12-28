# frozen_string_literal: true

require 'spec_helper'

RSpec.describe RubyLLM::Providers::Sidehop::Models do
  let(:body) do
    {
      'data' => [
        {
          'id' => 'glm-5.3', 'object' => 'model', 'created' => 1_790_000_000, 'owned_by' => 'Z.ai',
          'context_length' => 1_048_576, 'endpoint' => '/v1/chat/completions',
          'pricing' => { 'input' => 0.47, 'cached_input' => 0.09, 'output' => 1.57 },
          'supported_parameters' => %w[tools response_format],
          'capabilities' => { 'tool_calls' => true, 'streaming' => true }
        },
        { 'id' => 'jev-1.14', 'endpoint' => '/v1/decisions' }
      ]
    }
  end
  let(:models) { described_class.parse_list_models_response(Struct.new(:body).new(body), 'sidehop') }

  it 'keeps chat models only' do
    expect(models.map(&:id)).to eq(['glm-5.3'])
  end

  it 'reads context window, capabilities and prices' do
    model = models.first

    expect(model.context_window).to eq(1_048_576)
    expect(model.capabilities).to contain_exactly('streaming', 'function_calling', 'structured_output')
    expect(model.pricing.to_h.dig(:text_tokens, :standard)).to include(
      input_per_million: 0.47, output_per_million: 1.57, cache_read_input_per_million: 0.09
    )
  end

  it 'ships a catalog with uncensored models' do
    catalog = RubyLLM.models.by_provider(:sidehop).map(&:id)

    expect(catalog).to include('glm-5.3', 'deepseek-v4.1-flash-1214-uncensored')
    expect(catalog).not_to include('jev-1.14')
  end
end
