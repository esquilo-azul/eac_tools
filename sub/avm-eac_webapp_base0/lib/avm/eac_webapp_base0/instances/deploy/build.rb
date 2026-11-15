# frozen_string_literal: true

module Avm
  module EacWebappBase0
    module Instances
      class Deploy
        module Build
          private

          attr_accessor :build_dir

          # @return [void]
          def build
            build_class.new(instance)
              .appended_directories(appended_directories)
              .commit_reference(commit_reference)
              .target_directory(build_dir)
              .template(eac_template)
              .variables_source(variables_source)
              .version(version)
              .perform
          end

          # @return [Class<Avm::EacWebappBase0::Instances::Build>]
          def build_class
            ::Avm::EacWebappBase0::Instances::Build
          end

          def create_build_dir
            self.build_dir = ::EacRubyUtils::Fs::Temp.directory
          end

          def remove_build_dir
            build_dir&.remove
          end
        end
      end
    end
  end
end
