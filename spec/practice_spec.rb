require 'rails_helper'

RSpec.describe "연습용 테스트" do
  it "1 더하기 1은 2여야 한다" do
    # expect(검사할 값).to eq(기대하는 정답)
    expect(1 + 1).to eq(2)
  end
end

# 새 글을 쓸 때 유효성 검사
# 1. 실패해야 정상인 케이스
RSpec.describe Post, type: :model do
  it "제목이 없으면 유효하지 않다. (저장 실패)" do
    post = Post.new(title: nil, body: "내용은 있음")
    expect(post).to be_invalid
  end

  # 2. 성공해야 정상인 케이스
  it "제목과 내용이 있으면 유효해야 한다 (저장 성공)" do
    post = Post.new(title: "제목 있음", body: "내용 있음")
    expect(post).to be_valid
  end
end
