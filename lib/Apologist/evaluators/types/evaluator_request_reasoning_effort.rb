# frozen_string_literal: true

module Apologist
  module Evaluators
    module Types
      module EvaluatorRequestReasoningEffort
        extend Apologist::Internal::Types::Enum

        NONE = "none"
        MINIMAL = "minimal"
        LOW = "low"
        MEDIUM = "medium"
        HIGH = "high"
        XHIGH = "xhigh"
        MAX = "max"
      end
    end
  end
end
