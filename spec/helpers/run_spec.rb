require 'rails_helper'
RSpec.describe Run do
  describe "::format" do
    context "when digit is false" do
      it "formats 2 digits correctly" do
        expect(Run.format("25",false)).to eq("2-5")
        expect(Run.format("2-5",false)).to eq("2-5")
      end
      it "formats 3 digits correctly" do
        expect(Run.format("123",false)).to eq("12-3")
        expect(Run.format("12-3",false)).to eq("12-3")
      end
      it "formats 5 digits correctly" do
        expect(Run.format("12345",false)).to eq("1.234-5")
        expect(Run.format("1234-5",false)).to eq("1.234-5")
        expect(Run.format("1.234-5",false)).to eq("1.234-5")
      end
      it "formats 6 digits correctly" do
        expect(Run.format("612345",false)).to eq("61.234-5")
        expect(Run.format("61234-5",false)).to eq("61.234-5")
        expect(Run.format("61.234-5",false)).to eq("61.234-5")
      end
      it "formats 8 digits correctly" do
        expect(Run.format("78612345",false)).to eq("7.861.234-5")
        expect(Run.format("7861234-5",false)).to eq("7.861.234-5")
        expect(Run.format("7861.234-5",false)).to eq("7.861.234-5")
        expect(Run.format("7.861.234-5",false)).to eq("7.861.234-5")
      end
      it "formats 9 digits correctly" do
        expect(Run.format("978612345",false)).to eq("97.861.234-5")
        expect(Run.format("97861234-5",false)).to eq("97.861.234-5")
        expect(Run.format("97861.234-5",false)).to eq("97.861.234-5")
        expect(Run.format("97.861.234-5",false)).to eq("97.861.234-5")
      end
    end
    context "when digit is true" do
      it "formats 2 digits correctly" do
        expect(Run.format("25",true)).to eq("2")
        expect(Run.format("2-5",true)).to eq("2")
      end
      it "formats 3 digits correctly" do
        expect(Run.format("123",true)).to eq("12")
        expect(Run.format("12-3",true)).to eq("12")
      end
      it "formats 5 digits correctly" do
        expect(Run.format("12345",true)).to eq("1.234")
        expect(Run.format("1234-5",true)).to eq("1.234")
        expect(Run.format("1.234-5",true)).to eq("1.234")
      end
      it "formats 6 digits correctly" do
        expect(Run.format("612345",true)).to eq("61.234")
        expect(Run.format("61234-5",true)).to eq("61.234")
        expect(Run.format("61.234-5",true)).to eq("61.234")
      end
      it "formats 8 digits correctly" do
        expect(Run.format("78612345",true)).to eq("7.861.234")
        expect(Run.format("7861234-5",true)).to eq("7.861.234")
        expect(Run.format("7861.234-5",true)).to eq("7.861.234")
        expect(Run.format("7.861.234-5",true)).to eq("7.861.234")
      end
      it "formats 9 digits correctly" do
        expect(Run.format("978612345",true)).to eq("97.861.234")
        expect(Run.format("97861234-5",true)).to eq("97.861.234")
        expect(Run.format("97861.234-5",true)).to eq("97.861.234")
        expect(Run.format("97.861.234-5",true)).to eq("97.861.234")
      end
    end
  end
end