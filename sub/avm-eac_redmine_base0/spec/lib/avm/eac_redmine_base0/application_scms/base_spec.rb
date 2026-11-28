# frozen_string_literal: true

RSpec.describe Avm::EacRedmineBase0::ApplicationScms::Base do
  let(:application) { Avm::Applications::Base.new('myapp') }
  let(:instance) { application.scm }

  before do
    {
      'type' => 'EacRedmineBase0', 'url' => 'https://redmine.example.net',
      'repos_path' => '/myapp', 'ssh_hostname' => 'redmine-git.example.net',
      'ssh_username' => 'myuser'
    }.each do |key, value|
      EacConfig::Node.context.current.entry("myapp.scm.#{key}").value = value
    end
  end

  it { expect(instance).to be_a(described_class) }

  it do
    expect(instance.git_https_url.to_s).to eq('https://redmine.example.net/myapp.git')
  end

  it do
    expect(instance.git_ssh_url.to_s).to eq('ssh://myuser@redmine-git.example.net/myapp.git')
  end
end
