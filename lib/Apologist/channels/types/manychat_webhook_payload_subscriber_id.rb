# frozen_string_literal: true

module Apologist
  module Channels
    module Types
      # Manychat subscriber id. The Agent stores this as the contact.
      class ManychatWebhookPayloadSubscriberID < Internal::Types::Model
        extend Apologist::Internal::Types::Union

        member -> { Integer }

        member -> { String }
      end
    end
  end
end
