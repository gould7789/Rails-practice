class Post < ApplicationRecord
  validates :title, presence: { message: "을 입력하지 않았습니다." }, uniqueness: true
  validates :body, presence: { message: "을 5문장 이상 입력해주세요." }, length: { minimum: 5 }
end
