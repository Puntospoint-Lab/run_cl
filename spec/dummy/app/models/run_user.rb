class RunUser < User
  include RunCl::ActAsRun
  has_run_cl :rut, uniq_run: false # skip uniqueeness validation
end
