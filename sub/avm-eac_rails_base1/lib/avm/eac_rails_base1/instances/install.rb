# frozen_string_literal: true

module Avm
  module EacRailsBase1
    module Instances
      class Install < ::Avm::EacWebappBase0::Instances::Install
        TMP_SUBPATH = 'tmp'

        set_callback :write_on_target, :before do
          check_rubygems_access
        end

        # @return [void]
        # @raise [EacEnvs::Http::Error]
        def check_rubygems_access
          infom "Checkin access to gems provider (\"#{instance.gemfile_source}\")..."
          ::EacEnvs::Http::Request.new.url(instance.gemfile_source).response.body_data_or_raise
        end

        # @return [void]
        def setup_files_units
          super
          setup_files_unit(TMP_SUBPATH, TMP_SUBPATH)
        end
      end
    end
  end
end
