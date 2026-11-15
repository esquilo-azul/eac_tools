# frozen_string_literal: true

module Avm
  module EacWebappBase0
    module Instances
      class Build
        acts_as_immutable
        enable_memoized
        enable_speaker
        immutable_accessor :appended_directory, type: :array
        immutable_accessor :commit_reference, :target_directory, :template, :variables_source,
                           :version
        common_constructor :instance

        # @return [Array<Object>]
        def immutable_constructor_args
          [instance]
        end

        # @return [void]
        def perform
          on_source_dir do
            build_content
            append_instance_content
          end
        end

        protected

        attr_accessor :source_dir

        def append_instance_content
          ::Avm::Files::Appender
            .new
            .variables_source_set(variables_source)
            .append_templatized_directory(template)
            .append_templatized_directories(appended_directories)
            .append_file_content(version_target_path, version)
            .write_appended_on(target_directory)
        end

        def build_content
          ::FileUtils.copy_entry(source_dir.to_path, target_directory.to_path)
        end

        def build_dir_env
          ::EacRubyUtils::Envs.local
        end

        # @return [void]
        def on_source_dir
          self.source_dir = ::EacRubyUtils::Fs::Temp.directory
          write_source
          yield
        ensure
          source_dir&.remove
        end

        # @return [Avm::Sources::Base]
        memoize def source
          instance.application.local_source.class.new(source_dir)
        end

        # @return [String]
        def version_target_path
          ::Avm::EacWebappBase0::Instances::Base::DeployInfo::DEPLOY_INFO_SUBPATH
        end

        # @return [void]
        def write_source
          infom 'Writing Git source code...'
          instance.application.local_source.scm.commit(commit_reference).deploy_to_env_path(
            build_dir_env,
            source_dir
          ).variables_source_set(variables_source).run
        end
      end
    end
  end
end
