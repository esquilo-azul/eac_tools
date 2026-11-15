# frozen_string_literal: true

module Avm
  module EacRedmineBase0
    module Instances
      class Deploy < ::Avm::EacRailsBase1::Instances::Deploy
        protected

        # @return [Class<Avm::EacRedmineBase0::Instances::Install>]
        def install_class
          ::Avm::EacRedmineBase0::Instances::Install
        end
      end
    end
  end
end
