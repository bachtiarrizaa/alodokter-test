require "test_helper"

class MessageTest < ActiveSupport::TestCase
  test "U4: rejects empty and whitespace-only bodies" do
    [ nil, "", "   ", "\n\t " ].each do |body|
      message = Message.new(consultation: consultations(:active), sender: :user, body: body)

      assert_not message.valid?, "expected #{body.inspect} to be invalid"
      assert_includes message.errors[:body], "can't be blank"
    end
  end
end
