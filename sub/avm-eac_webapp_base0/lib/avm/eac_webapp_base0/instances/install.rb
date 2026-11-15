# frozen_string_literal: true

module Avm
  module EacWebappBase0
    module Instances
      class Install
        JOBS = %w[write_on_target setup_files_units].freeze

        include ::Avm::Entries::Jobs::Base

        attr_reader :package_directory

        # @param directory [Pathname]
        # @return [self]
        def package_directory_set(directory)
          @package_directory = directory
          self
        end

        # @return [Avm::Result]
        def perform
          instance.on_disabled_processes { run }
        end

        def setup_files_units
          instance.data_package.units.values.map(&:installation_files_data).select(&:present?) # rubocop:disable Rails/CompactBlank
            .each { |unit_install| setup_files_unit(unit_install.key, unit_install.subpath) }
        end

        def write_on_target
          ::Avm::Files::Deploy.new(
            instance.host_env,
            instance.read_entry(::Avm::Instances::EntryKeys::INSTALL_PATH)
          ).append_plain_directory(package_directory).run
        end

        require_sub __FILE__, require_mode: :kernel
      end
    end
  end
end
