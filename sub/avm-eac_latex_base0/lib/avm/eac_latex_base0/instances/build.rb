# frozen_string_literal: true

module Avm
  module EacLatexBase0
    module Instances
      class Build < ::Avm::EacWebappBase0::Instances::Build
        delegate :pdf_path, to: :variables_source

        protected

        # @return [void]
        def build_content
          ::Avm::EacLatexBase0::Sources::Build.new(project,
                                                   output_file: target_directory.join(pdf_path))
        end

        # @return [Avm::EacLatexBase0::Sources::Base]
        memoize def project
          ::Avm::EacLatexBase0::Sources::Base.new(
            instance.source_instance.read_entry(::Avm::Instances::EntryKeys::INSTALL_PATH)
          )
        end
      end
    end
  end
end
