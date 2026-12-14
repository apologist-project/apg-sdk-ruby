# frozen_string_literal: true

module Apologist
  module Corpus
    module Types
      class CorpusSearchRequestFiltersLanguagesItem < Internal::Types::Model
        extend Apologist::Internal::Types::Union

        member -> { String }

        member -> { Integer }
      end
    end
  end
end
