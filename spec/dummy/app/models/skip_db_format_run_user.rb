class SkipDbFormatRunUser < User
  include RunCl::ActAsRun
  has_run_cl :rut, skip_db_format_clear: true, uniq_run: false
end