require "spec_helper"

RSpec.describe Run do
  describe "::format" do
    it { expect(subject).to respond_to :format }

    context "when digit is true" do
      it "formats 2 digits correctly" do
        expect(described_class.format("25", digit: true)).to eq("2-5")
        expect(described_class.format("2-5", digit: true)).to eq("2-5")
      end
      it "formats 3 digits correctly" do
        expect(described_class.format("123", digit: true)).to eq("12-3")
        expect(described_class.format("12-3", digit: true)).to eq("12-3")
      end
      it "formats 5 digits correctly" do
        expect(described_class.format("12345", digit: true)).to eq("1.234-5")
        expect(described_class.format("1234-5", digit: true)).to eq("1.234-5")
        expect(described_class.format("1.234-5", digit: true)).to eq("1.234-5")
      end
      it "formats 6 digits correctly" do
        expect(described_class.format("612345", digit: true)).to eq("61.234-5")
        expect(described_class.format("61234-5", digit: true)).to eq("61.234-5")
        expect(described_class.format("61.234-5", digit: true)).to eq("61.234-5")
      end
      it "formats 8 digits correctly" do
        expect(described_class.format("78612345", digit: true)).to eq("7.861.234-5")
        expect(described_class.format("7861234-5", digit: true)).to eq("7.861.234-5")
        expect(described_class.format("7861.234-5", digit: true)).to eq("7.861.234-5")
        expect(described_class.format("7.861.234-5", digit: true)).to eq("7.861.234-5")
      end
      it "formats 9 digits correctly" do
        expect(described_class.format("978612345", digit: true)).to eq("97.861.234-5")
        expect(described_class.format("97861234-5", digit: true)).to eq("97.861.234-5")
        expect(described_class.format("97861.234-5", digit: true)).to eq("97.861.234-5")
        expect(described_class.format("97.861.234-5", digit: true)).to eq("97.861.234-5")
      end
    end

    context "when digit is false" do
      it "formats 2 digits correctly" do
        expect(described_class.format("25", digit: false)).to eq("2")
        expect(described_class.format("2-5", digit: false)).to eq("2")
      end
      it "formats 3 digits correctly" do
        expect(described_class.format("123", digit: false)).to eq("12")
        expect(described_class.format("12-3", digit: false)).to eq("12")
      end
      it "formats 5 digits correctly" do
        expect(described_class.format("12345", digit: false)).to eq("1.234")
        expect(described_class.format("1234-5", digit: false)).to eq("1.234")
        expect(described_class.format("1.234-5", digit: false)).to eq("1.234")
      end
      it "formats 6 digits correctly" do
        expect(described_class.format("612345", digit: false)).to eq("61.234")
        expect(described_class.format("61234-5", digit: false)).to eq("61.234")
        expect(described_class.format("61.234-5", digit: false)).to eq("61.234")
      end
      it "formats 8 digits correctly" do
        expect(described_class.format("78612345", digit: false)).to eq("7.861.234")
        expect(described_class.format("7861234-5", digit: false)).to eq("7.861.234")
        expect(described_class.format("7861.234-5", digit: false)).to eq("7.861.234")
        expect(described_class.format("7.861.234-5", digit: false)).to eq("7.861.234")
      end
      it "formats 9 digits correctly" do
        expect(described_class.format("978612345", digit: false)).to eq("97.861.234")
        expect(described_class.format("97861234-5", digit: false)).to eq("97.861.234")
        expect(described_class.format("97861.234-5", digit: false)).to eq("97.861.234")
        expect(described_class.format("97.861.234-5", digit: false)).to eq("97.861.234")
      end
    end

    context "when run is nil" do
      it "returns nil" do
        expect(described_class.format(nil)).to eq(nil)
      end
    end
  end

  describe "::remove_format" do
    context "when digit is true" do
      it "removes format correctly" do
        expect(described_class.remove_format("32.457.653-1", digit: true)).to eq("324576531")
      end
    end

    context "when digit is false" do
      it "removes format correctly" do
        expect(described_class.remove_format("32.457.653-1", digit: false)).to eq("32457653")
      end
    end
  end

  describe "::generate" do
    it "generates valid runs" do
      expect(described_class.valid?(described_class.generate)).to eq(true)
    end
  end

  describe "::valid?" do
    context "when run has dots and dashes" do
      it "returns true for all valid digits" do
        expect(described_class.valid?("12.647.144-0")).to eq(true)
        expect(described_class.valid?("22.418.461-1")).to eq(true)
        expect(described_class.valid?("8.915.500-2")).to eq(true)
        expect(described_class.valid?("7.308.294-3")).to eq(true)
        expect(described_class.valid?("8.635.879-4")).to eq(true)
        expect(described_class.valid?("15.146.092-5")).to eq(true)
        expect(described_class.valid?("19.936.140-6")).to eq(true)
        expect(described_class.valid?("10.021.387-7")).to eq(true)
        expect(described_class.valid?("11.632.106-8")).to eq(true)
        expect(described_class.valid?("10.950.171-9")).to eq(true)
        expect(described_class.valid?("15.560.204-k")).to eq(true)
      end

      it "returns false for all invalid digits" do
        expect(described_class.valid?("12.647.144-5")).to eq(false)
        expect(described_class.valid?("22.418.461-3")).to eq(false)
        expect(described_class.valid?("8.915.500-7")).to eq(false)
        expect(described_class.valid?("7.308.294-6")).to eq(false)
        expect(described_class.valid?("8.635.879-5")).to eq(false)
        expect(described_class.valid?("15.146.092-4")).to eq(false)
        expect(described_class.valid?("19.936.140-2")).to eq(false)
        expect(described_class.valid?("10.021.387-1")).to eq(false)
        expect(described_class.valid?("11.632.106-6")).to eq(false)
        expect(described_class.valid?("10.950.171-5")).to eq(false)
        expect(described_class.valid?("15.560.204-3")).to eq(false)
      end
    end
    context "when run has dashes" do
      it "returns true for all digits" do
        expect(described_class.valid?("12647144-0")).to eq(true)
        expect(described_class.valid?("22418461-1")).to eq(true)
        expect(described_class.valid?("8915500-2")).to eq(true)
        expect(described_class.valid?("7308294-3")).to eq(true)
        expect(described_class.valid?("8635879-4")).to eq(true)
        expect(described_class.valid?("15146092-5")).to eq(true)
        expect(described_class.valid?("19936140-6")).to eq(true)
        expect(described_class.valid?("10021387-7")).to eq(true)
        expect(described_class.valid?("11632106-8")).to eq(true)
        expect(described_class.valid?("10950171-9")).to eq(true)
        expect(described_class.valid?("15560204-k")).to eq(true)
      end

      it "returns false for all invalid digits" do
        expect(described_class.valid?("12647144-2")).to eq(false)
        expect(described_class.valid?("22418461-4")).to eq(false)
        expect(described_class.valid?("8915500-7")).to eq(false)
        expect(described_class.valid?("7308294-5")).to eq(false)
        expect(described_class.valid?("8635879-3")).to eq(false)
        expect(described_class.valid?("15146092-2")).to eq(false)
        expect(described_class.valid?("19936140-1")).to eq(false)
        expect(described_class.valid?("10021387-1")).to eq(false)
        expect(described_class.valid?("11632106-2")).to eq(false)
        expect(described_class.valid?("10950171-2")).to eq(false)
        expect(described_class.valid?("15560204-2")).to eq(false)
      end
    end

    context "when run has no dashes or dots" do
      it "returns true for all valid digits" do
        expect(described_class.valid?("126471440")).to eq(true)
        expect(described_class.valid?("224184611")).to eq(true)
        expect(described_class.valid?("89155002")).to eq(true)
        expect(described_class.valid?("73082943")).to eq(true)
        expect(described_class.valid?("86358794")).to eq(true)
        expect(described_class.valid?("151460925")).to eq(true)
        expect(described_class.valid?("199361406")).to eq(true)
        expect(described_class.valid?("100213877")).to eq(true)
        expect(described_class.valid?("116321068")).to eq(true)
        expect(described_class.valid?("109501719")).to eq(true)
        expect(described_class.valid?("15560204k")).to eq(true)
      end

      it "returns false for all invalid digits" do
        expect(described_class.valid?("126471442")).to eq(false)
        expect(described_class.valid?("224184614")).to eq(false)
        expect(described_class.valid?("89155005")).to eq(false)
        expect(described_class.valid?("73082945")).to eq(false)
        expect(described_class.valid?("86358795")).to eq(false)
        expect(described_class.valid?("151460927")).to eq(false)
        expect(described_class.valid?("199361404")).to eq(false)
        expect(described_class.valid?("100213872")).to eq(false)
        expect(described_class.valid?("116321061")).to eq(false)
        expect(described_class.valid?("109501711")).to eq(false)
        expect(described_class.valid?("155602041")).to eq(false)
      end
    end
  end
end
