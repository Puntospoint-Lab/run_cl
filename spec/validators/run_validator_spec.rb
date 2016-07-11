require 'rails_helper'
RSpec.describe "RunValidator" do
  it "validates valid run format" do
    expect(RunUser.new(rut: "12.647.144-0")).to be_valid
    expect(RunUser.new(rut: "12647144-0")).to be_valid
    expect(RunUser.new(rut: "126471440")).to be_valid
  end
  it "validates invalid run format" do
    expect(RunUser.new(rut: "12.647.144-2")).to have(1).error_on(:rut)
    expect(RunUser.new(rut: "12.647..144-2")).to have(1).error_on(:rut)
    expect(RunUser.new(rut: "12..647.144-2")).to have(1).error_on(:rut)
    expect(RunUser.new(rut: "12647144--2")).to have(1).error_on(:rut)
    expect(RunUser.new(rut: "12647144-3")).to have(1).error_on(:rut)
    expect(RunUser.new(rut: "126471444")).to have(1).error_on(:rut)
  end
end