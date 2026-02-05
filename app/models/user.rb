class User < ApplicationRecord
  # blogs라는 데이터테이블을 가지고 있다는 의미
  has_many :blogs
end
