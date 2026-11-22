# frozen_string_literal: true

module Avm
  module EacAsciidoctorBase0
    module Instances
      class Deploy < ::Avm::EacWebappBase0::Instances::Deploy
        protected

        # @return [Class<Avm::EacAsciidoctorBase0::Instances::DeployBuild>]
        def build_class
          ::Avm::EacAsciidoctorBase0::Instances::DeployBuild
        end
      end
    end
  end
end
