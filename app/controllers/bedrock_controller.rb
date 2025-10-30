require 'rest-client'

class BedrockController < ApplicationController
  skip_before_action :verify_authenticity_token

  def prompt
    message = params.require(:message)

    response = RestClient::Request.execute(
      method: :post,
      url: "https://bedrock-runtime.us-east-1.amazonaws.com/model/us.anthropic.claude-3-5-haiku-20241022-v1:0/converse",
      payload: {
        "messages": [
          { "role": "user", 
          "content": [{"text": message.to_s}] 
        }]
      }.to_json,
      headers: {
        content_type: :json,
        Authorization: "Bearer #{ENV['AWS_BEARER_TOKEN_BEDROCK']}"
      }
    )
    response_message = JSON.parse(response.body).dig("output","message","content")[0]["text"]


    render json: { output: response_message }
  end
end


