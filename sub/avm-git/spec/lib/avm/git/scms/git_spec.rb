# frozen_string_literal: true

RSpec.describe Avm::Git::Scms::Git do
  include_examples 'in_avm_registry', 'scms'

  describe '#sub_add' do
    let(:parent_repo) { stubbed_git_local_repo }
    let(:sub_repo) { stubbed_git_local_repo }
    let(:instance) { described_class.new(parent_repo.root_path) }
    let(:sub_path) { parent_repo.root_path.join('sub', 'mysub') }
    let(:application) do
      instance_double(
        Avm::Applications::Base,
        scm: instance_double(
          Avm::Git::ApplicationScms::Base,
          git_https_url: Addressable::URI.parse(sub_repo.root_path.to_path)
        )
      )
    end

    before do
      parent_repo.random_commit
      sub_repo.random_commit
      sub_repo.command('checkout', '-b', 'mybranch').execute!
      sub_repo.file('mybranch.txt').write('mybranch')
      sub_repo.command('add', 'mybranch.txt').execute!
      sub_repo.command('commit', '-m', 'mybranch.txt').execute!
      sub_repo.command('checkout', '-').execute!
    end

    context 'without branch' do
      before { instance.sub_add(Pathname.new('sub/mysub'), application) }

      it { expect(sub_path.join('.gitrepo')).to be_file }
      it { expect(sub_path.join('mybranch.txt')).not_to exist }
    end

    context 'with branch' do
      before do
        instance.sub_add(Pathname.new('sub/mysub'), application, 'mybranch')
      end

      it { expect(sub_path.join('.gitrepo')).to be_file }
      it { expect(sub_path.join('mybranch.txt')).to be_file }
    end
  end
end
