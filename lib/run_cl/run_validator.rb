# encoding: utf-8

class RunValidator < ActiveModel::Validator
  def validate record
    options[:attributes].each do |attribute|
      # record.errors[:run] << I18n.t('run.invalid') unless valid_run? record
      record.errors[attribute.to_sym] << 'no es válido' unless Run.valid_run? record.send(attribute)
    end
  end
end