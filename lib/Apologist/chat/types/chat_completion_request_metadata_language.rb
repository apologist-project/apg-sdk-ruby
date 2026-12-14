# frozen_string_literal: true

module Apologist
  module Chat
    module Types
      # A 2-letter code, a 3-letter code, a locale, `auto`, or a language id. A numeric string is a code. The response
      # language is the 3-letter code.
      class ChatCompletionRequestMetadataLanguage < Internal::Types::Model
        extend Apologist::Internal::Types::Union

        member -> { String }

        member -> { Integer }
      end
    end
  end
end
