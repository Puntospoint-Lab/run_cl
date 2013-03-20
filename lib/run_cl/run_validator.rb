# encoding: utf-8

class RunValidator < ActiveModel::Validator
  def validate record
    options[:attributes].each do |attribute|
      # record.errors[:run] << I18n.t('run.invalid') unless valid_run? record
      record.errors[attribute.to_sym] << 'no es válido' unless valid_run? record, attribute
    end
  end

  private

  def valid_run? record, attribute
    if run = record.send(attribute).presence
      record.send("#{attribute}=", (( run = run.match(/^(\d+)[^\d*](\d+)[^\d*](\d+)[^\d*](\d|k)|(\d+)[^\d*](\d|k)|(\d+k)|(\d+)$/i).to_s ) =~ /\.|\-/ ? run.gsub!(/\.|\-/, '') : run))
      RunCl::Run.check_run record.send(attribute).chop, record.send(attribute).last
    else
      false
    end
  end
end