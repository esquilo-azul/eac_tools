# frozen_string_literal: true

require 'net/http'

module Avm
  module EacWebappBase0
    module Instances
      class Deploy
        require_sub __FILE__, include_modules: true, require_mode: :kernel

        DEFAULT_REFERENCE = 'HEAD'

        REQUEST_TEST_JOB = 'request_test'
        JOBS = (%w[create_build_dir build install] + [REQUEST_TEST_JOB] +
                %w[assert_instance_branch]).freeze

        include ::Avm::Entries::Jobs::Base

        lists.add_symbol :option, :appended_directories, :no_request_test, :reference,
                         :remote_read, :remote_write

        def option_list
          ::Avm::EacWebappBase0::Instances::Deploy.lists.option
        end

        def run
          super
        ensure
          remove_build_dir
        end

        def start_banner
          infov 'Instance', instance
          infov 'Git reference (User)', git_reference.if_present('- BLANK -')
          infov 'Git remote name', git_remote_name
          infov 'Git reference (Found)', git_reference_found
          infov 'Git commit SHA1', commit_reference
          infov 'Appended directories', appended_directories
        end

        def assert_instance_branch
          return unless remote_write?

          infom 'Setting instance branch...'
          git.command('push', git_remote_name, "#{commit_reference}:refs/heads/#{instance.id}",
                      '-f').execute!
        end

        def request_test
          infom 'Requesting web interface...'
          ::EacEnvs::Http::Request.new.url(instance.read_entry('web.url'))
            .timeout(instance.install_request_test_timeout).response.raise_unless_200
        end

        protected

        # @return [void]
        # @raise [Avm::Result::Error]
        def install
          result = install_class.new(instance).package_directory_set(build_dir).perform
          raise ::Avm::Result::Error, result.to_s if result.error?
        end

        # @return [Class<Avm::EacWebappBase0::Instances::Install>]
        def install_class
          ::Avm::EacWebappBase0::Instances::Install
        end

        def jobs
          r = super
          r.delete(REQUEST_TEST_JOB) if options[OPTION_NO_REQUEST_TEST]
          r
        end
      end
    end
  end
end
