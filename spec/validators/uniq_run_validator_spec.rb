require 'rails_helper'
RSpec.describe "UniqRunValidator" do
  context "when run 12.647.144-0 is saved" do
    before(:context) do
      UniqRunUser.new(rut: "12.647.144-0").save!
    end

    after(:context) do
      User.destroy_all
    end
    
    it "validates 12.647.144-0 uniqueness" do
      expect(UniqRunUser.new(rut: "12.647.144-0")).to have(1).error_on(:rut)
      expect(UniqRunUser.new(rut: "12647144-0")).to have(1).error_on(:rut)
      expect(UniqRunUser.new(rut: "126471440")).to have(1).error_on(:rut)
    end

    it "validates other runs correctly" do
      expect(UniqRunUser.new(rut: "12.647.144-3")).to be_valid
      expect(UniqRunUser.new(rut: "12647144-4")).to be_valid
      expect(UniqRunUser.new(rut: "126471445")).to be_valid
    end
  end
end