class Movie < ApplicationRecord
  has_many :bookmarks

  # 課題の条件：Bookmarkが存在する場合、そのMovieは削除できない
  # has_many を2回書くのではなく、1つにまとめます
  has_many :bookmarks, dependent: :restrict_with_error

  validates :title, presence: true, uniqueness: true
  validates :overview, presence: true
end
