require 'run_cl/version'
require 'run_cl/run'
require 'run_cl/run_validator'

# module RunCl
#   class Engine < ::Rails::Engine
#     # isolate_namespace RunCl
#   end
# end


LOCALE_PATH = File.expand_path(File.dirname(__FILE__) + '/../../config/locales/run.en.yml')
I18n.load_path.unshift(LOCALE_PATH)
# I18n.available_locales = ['en', 'es']
