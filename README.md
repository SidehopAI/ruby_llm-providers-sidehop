# ruby_llm-providers-sidehop

[RubyLLM](https://rubyllm.com) provider for [Sidehop](https://sidehop.com/), an OpenAI-compatible API for open models, uncensored ones included.

## Installation

```ruby
gem 'ruby_llm-providers-sidehop',
    github: 'SidehopAI/ruby_llm-providers-sidehop',
    require: 'ruby_llm/providers/sidehop'
```

Create a key at [sidehop.com/dashboard/keys](https://sidehop.com/dashboard/keys/), then:

```ruby
RubyLLM.configure do |config|
  config.sidehop_api_key = ENV['SIDEHOP_API_KEY']
end
```

## Usage

```ruby
chat = RubyLLM.chat(model: 'glm-5.3', provider: :sidehop)
chat.ask 'What is the capital of France?'

# An uncensored model
RubyLLM.chat(model: 'deepseek-v4.1-flash-1214-uncensored', provider: :sidehop)
```

Streaming, tools and structured output work as they do with any RubyLLM provider.

The gem ships Sidehop's model list with context windows, capabilities and prices, so `response.cost` works:

```ruby
RubyLLM.models.by_provider(:sidehop).each { |model| puts model.id }
```

Some uncensored models don't support tools. `model.supports?(:function_calling)` tells you which do.

### Zero data retention

Send a chat only to providers that keep neither prompts nor answers:

```ruby
RubyLLM.chat(model: 'deepseek-v4.1-flash-1214-uncensored', provider: :sidehop)
       .with_provider_options(zdr: true)
```

Most models have it. Some cost more with it, which `response.cost` doesn't include, and the rest raise an error. Details are in [Sidehop's docs](https://sidehop.com/docs/api/zero-data-retention/).

### Eco

Four models, including `deepseek-v4.1-flash-1214-uncensored` and `glm-5.4-uncensored`, cost 25% less with `.with_provider_options(service_tier: 'eco')`. The request may wait up to two minutes, and `response.cost` still shows the normal price. The DeepSeek one can't combine Eco with `zdr`. For large offline jobs, Sidehop's [Batch API](https://sidehop.com/docs/api/batch/) is half price; this gem doesn't use it.

## Development

Put `SIDEHOP_API_KEY` in `.env`.

```sh
bundle install
bundle exec rake models   # refresh models.json
bundle exec rake          # rubocop and specs
```

Specs record real API responses with VCR and replay them in CI.

## License

MIT
