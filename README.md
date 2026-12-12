[![Ruby](https://github.com/gangelo/ProtectedConstructor/actions/workflows/ruby.yml/badge.svg)](https://github.com/gangelo/ProtectedConstructor/actions/workflows/ruby.yml)
[![GitHub version](https://badge.fury.io/gh/gangelo%2FProtectedConstructor.svg?refresh=9)](https://badge.fury.io/gh/gangelo%2FProtectedConstructor.svg)
[![Gem Version](https://badge.fury.io/rb/ProtectedConstructor.svg?refresh=9)](https://badge.fury.io/rb/ProtectedConstructor.svg)
[![Documentation](https://img.shields.io/badge/docs-rdoc.info-blue.svg)](https://www.rubydoc.info/gems/ProtectedConstructor/)
[![Report Issues](https://img.shields.io/badge/report-issues-red.svg)](https://github.com/gangelo/ProtectedConstructor/issues)
[![License](https://img.shields.io/badge/license-MIT-yellowgreen.svg)](#license)

# ProtectedConstructor
Provides a module that may be included in a Ruby class, that protects the constructor; good for enforcing
instantiation of classes using, for instance, a class factory. The code itself is not mine, I just wrapped it
in a gem and provided the examples; sorry, I don't remember the origin of the code to give credit.

## Compatibility

ProtectedConstructor 5.0 supports CRuby 3.3, 3.4, and 4.0. CI tests the latest patch
of each series on Linux, macOS, and Windows. Local development uses Ruby 4.0.10.
Ruby 3.2 support ended with version 4.x; upgrade Ruby before installing 5.0.
The gem has no runtime dependencies.

## Installation

Add this line to your application's Gemfile:

    gem 'ProtectedConstructor'

And then execute:

    $ bundle

Or install it yourself as:

    $ gem install ProtectedConstructor

## Usage

    require 'protected_constructor'

    class Klass
      include ProtectedConstructor

      def initialize
      end
    end

    module KlassFactory
      class << self
        public
        def create
          Klass.send(:new)
        end
      end
    end

    # Constructor is protected.
    klass = Klass.new # NoMethodError

    # Example using factory...
    klass = KlassFactory::create # works
    klass.nil?  # false
    klass.is_a?(Klass) # true

    # Example just using  #send...
    klass = Klass.send(:new)  # works
    klass.nil?  # false
    klass.is_a?(Klass)  # true

`ProtectedConstructor` changes the visibility of the class method `.new` to
protected. Subclasses inherit that visibility. Factories defined on the class can
call `new` directly; external factories can deliberately call `send(:new, ...)`.
Arguments, keywords, blocks, and initialization errors retain normal Ruby behavior.

This is a visibility convention, not an access-control boundary: `send` bypasses
visibility, `.allocate` remains available, and a class can redefine or expose `.new`.
Include the module in a class after defining any custom `.new` method you want to
protect. Including it in a module is unsupported.

## Development

1. Install and select the Ruby version in `.ruby-version`, then run `bundle install`.
2. Run `bundle exec rake` for the RSpec suite and RuboCop.
3. Run `bundle exec bundle-audit check --update` for dependency advisories.
4. Run `bundle exec reek lib` and `bundle exec yard doc --no-output --no-save`
   to check code smells and validate API documentation.
5. Build and inspect the package with `gem build ProtectedConstructor.gemspec`,
   then `ruby script/check_package.rb ProtectedConstructor-VERSION.gem`, replacing
   `VERSION` with the version in `lib/ProtectedConstructor/version.rb`.

CI runs these release checks in addition to the supported Ruby/platform matrix.
The package contains only library Ruby files, this README, the changelog, and the
license. Tests, development settings, and tooling are available in the repository.

## Releasing

1. Update `lib/ProtectedConstructor/version.rb`, compatibility documentation, and
   `CHANGELOG.md` on a feature branch; run all development checks.
2. Open a pull request and obtain the maintainer's explicit approval to merge.
3. After merging and green destination CI, use a clean checkout of the reviewed
   release commit and confirm the version, changelog date, and built package contents.
4. Obtain explicit publication approval, tag the reviewed commit as `vVERSION`,
   and publish the inspected package with `gem push ProtectedConstructor-VERSION.gem`.
5. Verify the version and package on RubyGems, and record the released commit SHA
   in the changelog through a reviewed documentation update.

## Contributing

1. Fork it
2. Create your feature branch (`git checkout -b my-new-feature`)
3. Commit your changes (`git commit -am 'Add some feature'`)
4. Push to the branch (`git push origin my-new-feature`)
5. Create new Pull Request

## License

Released under the [MIT License](LICENSE.txt).
