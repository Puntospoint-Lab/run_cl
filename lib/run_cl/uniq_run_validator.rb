# encoding: utf-8

class UniqRunValidator < ActiveModel::EachValidator
  def validate_each(record, attribute, value)
    run = Run.remove_format value

    matchers = []
    if record.new_record?
      matchers = record.class.where(attribute => run)
    else
      matchers = record.class.where('? = ? AND id != ?', attribute, run, record.id)
    end

    if options[:scope]
      matchers = matchers.where(options[:scope] => record.send(options[:scope]))
    end

    record.errors[attribute.to_sym] << (options[:message] || 'ya está en uso') if matchers.any?
  end

  # TODO - locales
  # record.errors[attribute.to_sym] << I18n.t('run.in_use') unless Run.valid? record.send(attribute)
end