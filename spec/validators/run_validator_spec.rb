require 'rails_helper'
RSpec.describe "RunValidator" do
  describe "validate" do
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

  describe "skip_db_format_clear" do
    context "skip_db_format_clear is false" do
      it "applies raw format on validate" do
        user = RunUser.new(rut: "12.647.144-0")
        expect{ user.valid? }.to change{ user.rut }.from("12.647.144-0").to("126471440")
      end
    end
    context "skip_db_format_clear is true" do
      it "applies same format on validate" do
        user = SkipDbFormatRunUser.new(rut: "12.647.144-0")
        expect{ user.valid? }.not_to change{ user.rut }
      end      
    end
  end
end