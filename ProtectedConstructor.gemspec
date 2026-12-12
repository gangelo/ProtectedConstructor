# frozen_string_literal: true

lib = File.expand_path('lib', __dir__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'ProtectedConstructor/version'

Gem::Specification.new do |spec|
  spec.name          = 'ProtectedConstructor'
  spec.version       = ProtectedConstructor::VERSION
  spec.authors       = ['Gene M. Angelo, Jr.']
  spec.email         = ['public.gma@gmail.com']
  spec.description   = 'ProtectedConstructor Gem'
  spec.summary       = 'Provides a module that may be included in a Ruby class, ' \
    'that protects the constructor; good for enforcing instantiation of classes ' \
    'using, for instance, a class factory.'
  spec.homepage      = 'https://github.com/gangelo/ProtectedConstructor'
  spec.license       = 'MIT'

  spec.required_ruby_version = Gem::Requirement.new('>= 3.3', '< 4.1')

  spec.metadata = {
    'source_code_uri' => spec.homepage,
    'changelog_uri' => "#{spec.homepage}/blob/main/CHANGELOG.md",
    'bug_tracker_uri' => "#{spec.homepage}/issues",
    'rubygems_mfa_required' => 'true'
  }

  spec.files = Dir['lib/**/*.rb', 'README.md', 'CHANGELOG.md', 'LICENSE.txt'].sort
  spec.require_paths = ['lib']
  spec.post_install_message = <<~POST_INSTALL
    Thank you for installing ProtectedConstructor.

    View the ProtectedConstructor README.md here: https://github.com/gangelo/ProtectedConstructor
    View the ProtectedConstructor CHANGELOG.md: https://github.com/gangelo/ProtectedConstructor/blob/main/CHANGELOG.md

                *
               ***
             *******
            *********
     ***********************
        *****************
          *************
         ******* *******
        *****       *****
       ***             ***
      **                 **

    Using ProtectedConstructor? ProtectedConstructor is made available free of charge. Please consider giving ProtectedConstructor a STAR on GitHub as well as sharing ProtectedConstructor with your fellow developers on social media.

    Knowing that ProtectedConstructor is being used and appreciated is a great motivator to continue developing and improving ProtectedConstructor.

    >>> Star it on github: https://github.com/gangelo/ProtectedConstructor
    >>> Share on social media: https://rubygems.org/gems/ProtectedConstructor

    Thank you!

    <3 Gene
  POST_INSTALL
end
