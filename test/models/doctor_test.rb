require "test_helper"

class DoctorTest < ActiveSupport::TestCase
  test "U1: requires a name and a specialty" do
    doctor = Doctor.new

    assert_not doctor.valid?
    assert_includes doctor.errors[:name], "can't be blank"
    assert_includes doctor.errors[:specialty], "can't be blank"
  end

  test "U2: filters by the selected specialty" do
    assert_equal [ doctors(:bima), doctors(:sari) ], Doctor.with_specialty("Dermatology").order(:name)
  end

  test "U3: returns every doctor when no specialty is given" do
    assert_equal Doctor.count, Doctor.with_specialty(nil).count
    assert_equal Doctor.count, Doctor.with_specialty("").count
  end
end
