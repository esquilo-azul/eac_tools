# frozen_string_literal: true

module Avm
  module EacRedmineBase0
    module Instances
      class Install < ::Avm::EacRailsBase1::Instances::Install
        APPENDED_JOBS = %w[run_installer].freeze
        JOBS = (::Avm::EacRailsBase1::Instances::Install::JOBS + APPENDED_JOBS).freeze

        define_callbacks(*APPENDED_JOBS)

        def run_installer
          infom 'Running installer'
          instance.run_installer
        end
      end
    end
  end
end
