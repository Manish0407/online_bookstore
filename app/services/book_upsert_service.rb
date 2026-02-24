class BookUpsertService
  def initialize(books_data)
    @books_data = books_data
  end

  def call
    ActiveRecord::Base.transaction do
      @books_data.each do |data|
        upsert_book(data)
      end
    end
  end

  private

  def upsert_book(data)
    category = find_or_create_category(data[:category])
    authors  = find_or_create_authors(data[:authors])
    tags     = find_or_create_tags(data[:tags])

    book = Book.find_or_initialize_by(title: data[:title])

    book.assign_attributes(
      description: data[:description],
      price: data[:price],
      category: category
    )

    book.save!

    book.authors = authors
    book.tags    = tags

    attach_cover_photo(book, data[:cover_photo_path]) if data[:cover_photo_path].present?
  end

  def find_or_create_category(name)
    Category.find_or_create_by!(name: name.strip)
  end

  def find_or_create_authors(author_names)
    author_names.map do |name|
      Author.find_or_create_by!(name: name.strip, email: "#{name.strip.downcase.gsub(/\s+/, '_')}@yopmail.com")
    end
  end

  def find_or_create_tags(tag_names)
    tag_names.map do |name|
      normalized = name.strip.downcase
      Tag.find_or_create_by!(name: normalized)
    end
  end

  def attach_cover_photo(book, path)
    return unless File.exist?(path)

    book.cover_photo.attach(
      io: File.open(path),
      filename: File.basename(path),
      content_type: Marcel::MimeType.for(Pathname.new(path))
    )
  end
end