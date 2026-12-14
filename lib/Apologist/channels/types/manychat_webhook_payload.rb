# frozen_string_literal: true

module Apologist
  module Channels
    module Types
      class ManychatWebhookPayload < Internal::Types::Model
        field :channel_id, -> { String }, optional: false, nullable: false, api_name: "channelId"

        field :manychat_webhook_secret, -> { String }, optional: true, nullable: false, api_name: "X-Manychat-Webhook-Secret"

        field :subscriber_id, -> { Apologist::Channels::Types::ManychatWebhookPayloadSubscriberID }, optional: true, nullable: false

        field :last_input_text, -> { String }, optional: true, nullable: false
      end
    end
  end
end
