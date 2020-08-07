require 'sqlite3'

ActiveRecord::Base.default_timezone = :utc
ActiveRecord::Base.time_zone_aware_attributes = true
ActiveRecord::Base.establish_connection({:adapter => 'sqlite3', :database => ':memory:'})
ActiveRecord::Migration.verbose = false
ActiveRecord::Schema.define(:version => 1) do
  create_table :employees, :force => true do |t|
    t.string :rut
    t.string :rut2
    t.string :rut3
  end
end

class Employee < ActiveRecord::Base
  validates :rut, run: true
  validates :rut2, run: {message: "Custom Error"}
  validates :rut3, run: {formatted: false}

  def rut=(value)
    super(Run.format(value))
  end

  def rut2=(value)
    super(Run.format(value))
  end

  def rut3=(value)
    super(Run.remove_format(value))
  end
end
