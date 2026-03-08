require 'rails_helper'

RSpec.describe "tweets/index", type: :view do
  before(:each) do
    assign(:tweets, [
      Tweet.create!(
        body: "MyText",
        likes: 2,
        retweets: 3
      ),
      Tweet.create!(
        body: "MyText",
        likes: 2,
        retweets: 3
      )
    ])
  end

  it "renders a list of tweets" do
    render
    cell_selector = 'div>p'
    assert_select cell_selector, text: Regexp.new("MyText".to_s), count: 2
    assert_select cell_selector, text: Regexp.new(2.to_s), count: 2
    assert_select cell_selector, text: Regexp.new(3.to_s), count: 2
  end
end
