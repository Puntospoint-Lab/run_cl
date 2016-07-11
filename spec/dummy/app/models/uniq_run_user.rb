class UniqRunUser < User
  include RunCl::ActAsRun
  has_run_cl :rut
end
