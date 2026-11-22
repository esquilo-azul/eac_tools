# frozen_string_literal: true

module Avm
  module EacLatexBase0
    module Instances
      class Deploy < ::Avm::EacWebappBase0::Instances::Deploy
        def title
          instance.id.humanize
        end

        def pdf_path
          "#{instance.id.underscore}.pdf"
        end

        def variables_source
          self
        end

        protected

        # @return [Class<Avm::EacLatexBase0::Instances::Build>]
        def build_class
          ::Avm::EacLatexBase0::Instances::Build
        end
      end
    end
  end
end
