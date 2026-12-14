# frozen_string_literal: true

module Apologist
  module Benchmarks
    module Types
      module BenchmarkRunRequestReasoningEffort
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
