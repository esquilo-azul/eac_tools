# frozen_string_literal: true

module Avm
  module EacRailsBase1
    module Instances
      class Deploy < ::Avm::EacWebappBase0::Instances::Deploy
        protected

        # @return [Class<Avm::EacRailsBase1::Instances::Install>]
        def install_class
          ::Avm::EacRailsBase1::Instances::Install
        end
      end
    end
  end
end
