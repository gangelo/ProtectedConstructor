# frozen_string_literal: true

# rubocop:disable Metrics/BlockLength
describe 'ProtectedConstructor', type: :module do
  let(:id) { 1 }

  describe 'when the module is included in a class' do
    subject do
      KlassFactory
    end

    describe '.new' do
      context 'when calling .new' do
        it 'raises an error' do
          expect { subject.new(id) }.to raise_error NoMethodError
        end
      end
    end

    describe '.<class factory method>' do
      let(:factory_class_object) { subject.create(id) }

      context 'when wrapped in a factory' do
        it 'creates an object' do
          expect(factory_class_object).to be_kind_of subject
          expect(factory_class_object.id).to eq id
        end
      end
    end
  end

  describe 'subclass inheritance' do
    subject do
      KlassFactoryTwo
    end

    let(:name) { 'john' }

    describe '.new' do
      context 'when calling .new' do
        it 'raises an error' do
          expect { subject.new(name, id) }.to raise_error NoMethodError
        end
      end
    end

    describe '.<class factory method>' do
      context 'when calling .<class factory method>' do
        let(:factory_class_object) { subject.create(name, id) }

        it 'does not raise an error' do
          expect { factory_class_object }.to_not raise_error
        end

        it 'returns a factory class object' do
          expect(factory_class_object).to be_kind_of subject
          expect(factory_class_object.name).to eq name
          expect(factory_class_object.id).to eq id
        end
      end
    end
  end
end
# rubocop:enable Metrics/BlockLength

RSpec.describe ProtectedConstructor do
  let(:klass) do
    Class.new do
      include ProtectedConstructor
    end
  end

  it 'makes new protected rather than private' do
    expect(klass.protected_methods).to include(:new)
    expect(klass.private_methods).not_to include(:new)
    expect(klass).not_to respond_to(:new)
  end

  it 'rejects public_send while allowing deliberate factory access' do
    expect { klass.public_send(:new) }.to raise_error(NoMethodError, /protected method/)
    expect(klass.send(:new)).to be_an_instance_of(klass)
  end

  it 'preserves protection in subclasses' do
    subclass = Class.new(klass)

    expect { subclass.new }.to raise_error(NoMethodError, /protected method/)
    expect(subclass.send(:new)).to be_an_instance_of(subclass)
  end

  it 'preserves positional arguments, keywords, and blocks through a factory' do
    factory = Class.new do
      include ProtectedConstructor

      attr_reader :result

      def self.create(*args, **kwargs, &block)
        new(*args, **kwargs, &block)
      end

      def initialize(value, factor:, &block)
        @result = block.call(value * factor)
      end
    end

    expect(factory.create(3, factor: 4) { |value| value + 1 }.result).to eq(13)
  end

  it 'does not change constructor visibility on unrelated classes' do
    other = Class.new
    klass

    expect(other.new).to be_an_instance_of(other)
    expect(Class.new).to be_a(Class)
  end

  it 'preserves an existing custom constructor' do
    factory = Class.new do
      def self.new(value)
        super(value + 1)
      end

      include ProtectedConstructor

      attr_reader :value

      def initialize(value)
        @value = value
      end
    end

    expect { factory.new(2) }.to raise_error(NoMethodError, /protected method/)
    expect(factory.send(:new, 2).value).to eq(3)
  end

  it 'propagates initialization failures unchanged' do
    factory = Class.new do
      include ProtectedConstructor

      def initialize
        raise ArgumentError, 'invalid construction'
      end
    end

    expect { factory.send(:new) }.to raise_error(ArgumentError, 'invalid construction')
  end
end
