FactoryBot.define do
  factory :employee do
    rut  { Run.for(:employee, :rut) }
    rut2 { Run.for(:employee, :rut2) }
    rut3 { Run.for(:employee, :rut3) }
  end

  factory :invalid_employee, class: Employee do
    rut  { "INVALID" }
    rut2 { "INVALID" }
    rut3 { "INVALID" }
  end

  factory :empty_employee, class: Employee do
    rut  { "" }
    rut2 { "" }
    rut3 { "" }
  end

  factory :unset_employee, class: Employee do
    rut  { nil }
    rut2 { nil }
    rut3 { nil }
  end
end
