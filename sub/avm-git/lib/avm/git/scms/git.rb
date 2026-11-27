# frozen_string_literal: true

module Avm
  module Git
    module Scms
      class Git < ::Avm::Scms::Base
        require_sub __FILE__, include_modules: true
        include ::Comparable

        COMMIT_DIRTY_DEFAULT_MESSAGE = 'Dirty files.'

        def <=>(other)
          git_repo <=> other.git_repo
        end

        # @param options [Hash<Symbol, Object>]
        # @return [Avm::Git::Issues::Complete]
        def completer(options = {})
          ::Avm::Git::Issue::Complete.new(self, options)
        end

        def git_repo
          @git_repo ||= ::EacGit::Local.new(path)
        end

        # @param from [Avm::Git::Scms::Git::Commit]
        # @param to [Avm::Git::Scms::Git::Commit]
        # @return [Avm::Git::Scms::Git::Interval]
        def interval(from, to)
          ::Avm::Git::Scms::Git::Interval.new(self, from, to)
        end

        # @param sub_path [Pathname]
        # @param application [Avm::Applications::Base]
        # @param branch [String, nil]
        # @return [void]
        def sub_add(sub_path, application, branch = nil)
          git_repo.command(
            'subrepo', 'clone', *branch.if_present([]) { |v| ['--branch', v] },
            application.scm.git_https_url.to_s,
            path.join(sub_path).relative_path_from(git_repo.root_path).to_path
          ).execute!
        end

        # @return [Enumerable<Avm::Git::Scms::GitSubrepo>]
        def subs
          git_repo.subrepos.map do |subrepo|
            ::Avm::Git::Scms::GitSubrepo.new(subrepo.subpath.expand_path(path))
          end
        end

        def valid?
          path.join('.git').exist?
        end
      end
    end
  end
end
