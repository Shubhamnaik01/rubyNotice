require "test_helper"

class NoticeTest < ActiveSupport::TestCase
  
  # Test 1: Title Length Validation
  test "should not save notice with a title exceeding 100 characters" do
    long_title = "a" * 101
    notice = Notice.new(
      title: long_title,
      body: "Valid body text",
      author_name: "Shubham",
      category: "General"
    )
    assert_not notice.valid?, "Notice is valid with a title over 100 characters"
    assert_includes notice.errors[:title], "is too long (maximum is 100 characters)"
  end

  # Test 2: Category Inclusion Validation
  test "should not save notice with an invalid category" do
    notice = Notice.new(
      title: "Valid Title",
      body: "Valid body text",
      author_name: "Shubham",
      category: "InvalidCategory"
    )
    assert_not notice.valid?, "Notice is valid with a category outside the allowed list"
    assert_includes notice.errors[:category], "is not included in the list"
  end

  # Test 3: Pinned Scope (Meaningful Scope Test)
  test "ordered scope should put pinned notices first" do
    # CLEAR FIXTURES FIRST
    Notice.delete_all 
    
    # Create an unpinned notice
    Notice.create!(title: "Old", body: "Body", author_name: "User", category: "General", pinned: false, created_at: 2.days.ago)
    
    # Create a pinned notice
    pinned = Notice.create!(title: "New Pinned", body: "Body", author_name: "User", category: "General", pinned: true, created_at: 1.day.ago)
    
    assert_equal pinned, Notice.ordered.first, "The pinned notice should be at the top of the ordered list"
  end
end