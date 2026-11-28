# frozen_string_literal: true

$LOAD_PATH.push File.expand_path('lib', __dir__)

require 'avm/eac_redmine_base0/version'

Gem::Specification.new do |s|
  s.name        = 'avm-eac_redmine_base0'
  s.version     = Avm::EacRedmineBase0::VERSION
  s.authors     = ['Put here the authors']
  s.summary     = 'Put here de description.'

  s.files = Dir['{lib,locale,template}/**/*']

  s.required_ruby_version = '>= 3.2' # rubocop:disable Gemspec/RequiredRubyVersion

  s.add_dependency 'avm', '~> 0.106'
  s.add_dependency 'avm-eac_generic_base0', '~> 0.16', '>= 0.16.2'
  s.add_dependency 'avm-eac_rails_base1', '~> 0.13'
  s.add_dependency 'avm-eac_ubuntu_base0', '~> 0.7', '>= 0.7.2'
  s.add_dependency 'avm-git', '~> 0.24'
  s.add_dependency 'eac_fs', '~> 0.20', '>= 0.20.3'
  s.add_dependency 'eac_rest', '~> 0.14'
  s.add_dependency 'eac_ruby_base1', '~> 0.1', '>= 0.1.2'

  s.add_development_dependency 'eac_ruby_gem_support', '~> 0.16'
end
