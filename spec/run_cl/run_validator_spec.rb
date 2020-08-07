require "spec_helper"

RSpec.describe RunValidator do
  delegate :build, :create, to: FactoryBot

  it 'has a valid factory' do
    expect(build(:employee)).to be_valid
  end

  describe ":format" do
    it "must have at least one error on :rut" do
      employee = build(:invalid_employee)
      employee.validate
      expect(employee.errors[:rut]).to_not be_empty

      employee = build(:empty_employee)
      employee.validate
      expect(employee.errors[:rut]).to_not be_empty

      employee = build(:unset_employee)
      employee.validate
      expect(employee.errors[:rut]).to_not be_empty
    end

    describe ":message" do
      it "fail with custom error" do
        employee = build(:invalid_employee)
        employee.validate
        expect(employee.errors[:rut2]).to include "Custom Error"
        expect(employee.errors[:rut2]).to_not include I18n.t(:run, scope: [:errors, :messages])

        employee = build(:empty_employee)
        employee.validate
        expect(employee.errors[:rut2]).to include "Custom Error"
        expect(employee.errors[:rut2]).to_not include I18n.t(:run, scope: [:errors, :messages])

        employee = build(:unset_employee)
        employee.validate
        expect(employee.errors[:rut2]).to include "Custom Error"
        expect(employee.errors[:rut2]).to_not include I18n.t(:run, scope: [:errors, :messages])
      end

      it "fail with generic error" do
        employee = build(:invalid_employee)
        employee.validate
        expect(employee.errors[:rut]).to_not include "Custom Error"
        expect(employee.errors[:rut]).to include I18n.t(:run, scope: [:errors, :messages])

        employee = build(:empty_employee)
        employee.validate
        expect(employee.errors[:rut]).to_not include "Custom Error"
        expect(employee.errors[:rut]).to include I18n.t(:run, scope: [:errors, :messages])

        employee = build(:unset_employee)
        employee.validate
        expect(employee.errors[:rut]).to_not include "Custom Error"
        expect(employee.errors[:rut]).to include I18n.t(:run, scope: [:errors, :messages])
      end
    end
  end

  describe ":uniqueness" do
    before(:each) do
      @employee = create :employee
    end

    context 'when rut not exists' do
      it "must not have errors on :rut" do
        employee = build(:employee)

        expect(employee.rut).to_not eq(@employee.rut)
        expect(employee).to be_valid
      end
    end

    context 'when rut exists' do
      subject { build(:employee, rut: @employee.rut) }

      it "must not be valid" do
        expect(subject).to_not be_valid
      end

      it "must not be valid" do
        subject.validate

        expect(subject.errors[:rut]).to_not be_empty
      end
    end

    context 'when is same rut' do
      it "must be valid" do
        expect(@employee).to be_valid
      end
    end
  end

  describe ':formatted' do
    it "add :rut format" do
      employee = build(:employee, rut: '111111111')
      expect(employee.rut).to eq('11.111.111-1')

      employee = build(:employee, rut: '11111111-1')
      expect(employee.rut).to eq('11.111.111-1')

      employee = build(:employee, rut: '11111111k')
      expect(employee.rut).to eq('11.111.111-k')

      employee = build(:employee, rut: '11111111-k')
      expect(employee.rut).to eq('11.111.111-k')

      employee = build(:employee, rut: '11111111K')
      expect(employee.rut).to eq('11.111.111-K')

      employee = build(:employee, rut: '11111111-K')
      expect(employee.rut).to eq('11.111.111-K')
    end

    it "remove :rut format" do
      employee = build(:employee, rut3: '11.111.111-1')
      expect(employee.rut3).to eq('111111111')

      employee = build(:employee, rut3: '11111111-1')
      expect(employee.rut3).to eq('111111111')

      employee = build(:employee, rut3: '11.111.111-k')
      expect(employee.rut3).to eq('11111111k')

      employee = build(:employee, rut3: '11.111.111-K')
      expect(employee.rut3).to eq('11111111K')
    end

    context 'when is saved in another format' do
      it "must have at least one error on :rut" do
        employee1 = create(:employee, rut3: '22.222.222-2')
        expect(employee1.rut3).to eq('222222222')

        employee2 = build(:employee, rut3: '22.222.222-2')
        expect(employee2.rut3).to eq('222222222')
        employee2[:rut3] = '22.222.222-2'
        expect(employee2.rut3).to eq('22.222.222-2')
        expect(employee2).to_not be_valid
        expect(employee2.errors[:rut3]).to_not be_empty
      end
    end
  end
end
