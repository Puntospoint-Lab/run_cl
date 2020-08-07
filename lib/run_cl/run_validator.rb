class RunValidator < ActiveModel::EachValidator
  def validate_each(record, attribute, value)
    unless options[:format] == false
      record.errors[attribute] << (options[:message] || I18n.t(:run, scope: [:errors, :messages])) unless Run.valid?(value)
    end

    unless options[:uniqueness] == false
      run = options[:formatted] == false ? Run.remove_format(value) : Run.format(value)

      matchers = record.class.where(attribute => run)

      unless record.new_record?
        matchers = matchers.where.not(id: record.id)
      end

      if options[:scope]
        matchers = matchers.where(options[:scope] => record.send(options[:scope]))
      end

      record.errors[attribute.to_sym] << (options[:message] || I18n.t(:uniq_run, scope: [:errors, :messages])) if matchers.any?
    end
  end
end
