# frozen_string_literal: true

require "minitest/autorun"
require "iso639/validator"

module Iso639
  module Validator
    class TestCode
      include ActiveModel::Validations
      include Iso639::Validator

      attr_accessor :code

      validates :code, iso639Code: true

      def initialize(code = nil)
        @code = code
      end
    end

    class TestOptionalAlpha3Code
      include ActiveModel::Validations
      include Iso639::Validator

      attr_accessor :code

      validates :code,
                iso639Code: true,
                length: { is: 3 },
                if: -> { code.present? }

      def initialize(code = nil)
        @code = code
      end
    end

    class TestFrenchName
      include ActiveModel::Validations
      include Iso639::Validator

      attr_accessor :name

      validates :name, iso639FrenchName: true

      def initialize(name = nil)
        @name = name
      end
    end

    class TestEnglishName
      include ActiveModel::Validations
      include Iso639::Validator

      attr_accessor :name

      validates :name, iso639EnglishName: true

      def initialize(name = nil)
        @name = name
      end
    end

    class TestCodeWithCustomMessage
      include ActiveModel::Validations
      include Iso639::Validator

      attr_accessor :code

      validates :code, iso639Code: { message: "is not an ISO 639 code" }

      def initialize(code = nil)
        @code = code
      end
    end

    class Iso639ValidatorTest < Minitest::Test
      def test_accepts_alpha2_codes
        assert_predicate TestCode.new("es"), :valid?
        assert_predicate TestCode.new("en"), :valid?
      end

      def test_accepts_alpha3_codes
        assert_predicate TestCode.new("spa"), :valid?
        assert_predicate TestCode.new("eng"), :valid?
      end

      def test_rejects_missing_and_unknown_codes
        missing = TestCode.new
        unknown = TestCode.new("zz")

        refute_predicate missing, :valid?
        refute_predicate unknown, :valid?
        assert_equal ["is invalid"], missing.errors[:code]
        assert_equal ["is invalid"], unknown.errors[:code]
      end

      def test_code_validation_is_case_sensitive
        refute_predicate TestCode.new("ES"), :valid?
        refute_predicate TestCode.new("ENG"), :valid?
      end

      def test_code_validator_does_not_accept_language_names
        refute_predicate TestCode.new("Spanish"), :valid?
        refute_predicate TestCode.new("espagnol"), :valid?
      end

      def test_optional_alpha3_code
        assert_predicate TestOptionalAlpha3Code.new, :valid?
        refute_predicate TestOptionalAlpha3Code.new("es"), :valid?
        assert_predicate TestOptionalAlpha3Code.new("spa"), :valid?
      end

      def test_french_name_validation
        assert_predicate TestFrenchName.new("français"), :valid?
        refute_predicate TestFrenchName.new("Español"), :valid?
        refute_predicate TestFrenchName.new, :valid?
      end

      def test_english_name_validation
        assert_predicate TestEnglishName.new("Russian"), :valid?
        refute_predicate TestEnglishName.new("russian"), :valid?
        refute_predicate TestEnglishName.new("Español"), :valid?
        refute_predicate TestEnglishName.new, :valid?
      end

      def test_custom_error_message
        record = TestCodeWithCustomMessage.new("zz")

        refute_predicate record, :valid?
        assert_equal ["is not an ISO 639 code"], record.errors[:code]
      end
    end
  end
end
