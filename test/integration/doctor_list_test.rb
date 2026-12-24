require "test_helper"

class DoctorListTest < ActionDispatch::IntegrationTest
  test "I1: lists doctors, filters them, and returns to the full list" do
    get root_path
    assert_response :success
    assert_select "li h2", count: 3
    assert_select "li", text: /Dr\. Lina Demo\s+Cardiology/

    get root_path(specialty: "Dermatology")
    assert_select "li h2", count: 2
    assert_select "li h2", text: "Dr. Lina Demo", count: 0
    assert_select "nav a[aria-current]", text: "Dermatology"

    assert_select "nav a[href=?]", root_path, text: "All"
    get root_path
    assert_select "li h2", count: 3
    assert_select "nav a[aria-current]", text: "All"
  end

  test "an unknown specialty shows an empty list" do
    get root_path(specialty: "Unknown")

    assert_response :success
    assert_select "li h2", count: 0
    assert_select "p", text: "No doctors found."
    assert_select "a[href=?]", root_path, text: "View all doctors"
  end
end
