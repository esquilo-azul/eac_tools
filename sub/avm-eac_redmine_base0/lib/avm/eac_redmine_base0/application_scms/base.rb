# frozen_string_literal: true

module Avm
  module EacRedmineBase0
    module ApplicationScms
      class Base < ::Avm::Git::ApplicationScms::Base
        REPOSITORY_URL_SUFFIX = '.git'

        # @return [Addressable::URI]
        def git_https_url
          application.scm_url.to_uri + repository_path
        end

        # @return [Addressable::URI]
        def git_ssh_url
          ::Addressable::URI.new(
            scheme: 'ssh',
            user: application.scm_ssh_username,
            host: application.scm_ssh_hostname,
            path: repository_path
          )
        end

        # @return [String]
        def to_s_type_specific
          git_https_url.to_s
        end

        protected

        # @return [String]
        def repository_path
          "#{application.scm_repos_path}#{REPOSITORY_URL_SUFFIX}"
        end
      end
    end
  end
end
