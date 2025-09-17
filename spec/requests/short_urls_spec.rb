require 'swagger_helper'

RSpec.describe 'api/v1/short_urls', type: :request do
  path '/api/v1/short_urls' do
    post('create short url') do
      tags 'ShortUrls'
      consumes 'application/json'
      parameter name: :short_url, in: :body, schema: {
        type: :object,
        properties: {
          long_url: { type: :string }
        },
        required: [ 'long_url' ]
      }

      response(201, 'short url created') do
        let(:short_url) { { long_url: 'https://example.com' } }
        run_test!
      end
    end
  end
end
