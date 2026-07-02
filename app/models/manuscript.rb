class Manuscript
  attr_accessor :id,
                :title,
                :authors,
                :content,
                :references

  def initialize(data)
    @id = data[:id]
    @title = data[:title]
    @authors = data[:authors]
    @content = data[:content]
    @references = data[:references]
  end

  def to_h
    {
      id: @id,
      title: @title,
      authors: @authors,
      content: @content,
      references: @references
    }
  end
end