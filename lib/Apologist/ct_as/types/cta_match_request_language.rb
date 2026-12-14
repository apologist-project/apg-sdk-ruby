# frozen_string_literal: true

module Apologist
  module CtAs
    module Types
      # Language code, `auto` to detect from the prompt, or a language id. A numeric string is a code.
      class CtaMatchRequestLanguage < Internal::Types::Model
        extend Apologist::Internal::Types::Union

        member -> { String }

        member -> { Integer }
      end
    end
  end
end
