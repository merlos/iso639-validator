# frozen_string_literal: true

require "iso639/validator/version"

require "active_model"
require "iso-639"

module Iso639
  module Validator
    class Iso639CodeValidator < ActiveModel::EachValidator
      def validate_each(record, attribute, value)
        return unless ISO_639.find_by_code(value).nil?

        record.errors.add(attribute, options[:message] || :invalid)
      end
    end

    class Iso639EnglishNameValidator < ActiveModel::EachValidator
      def validate_each(record, attribute, value)
        return unless ISO_639.find_by_english_name(value).nil?

        record.errors.add(attribute, options[:message] || :invalid)
      end
    end

    class Iso639FrenchNameValidator < ActiveModel::EachValidator
      def validate_each(record, attribute, value)
        return unless ISO_639.find_by_french_name(value).nil?

        record.errors.add(attribute, options[:message] || :invalid)
      end
    end
  end
end
