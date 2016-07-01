# encoding: utf-8

class RunValidator < ActiveModel::EachValidator
  def validate_each(record, attribute, value)
    record.errors[attribute] << (options[:message] || 'no es válido') unless Run.valid?(value)
  end

  # TODO - locales
  # record.errors[attribute.to_sym] << I18n.t('run.invalid') unless Run.valid? record.send(attribute)
end
