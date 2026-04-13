json.extract! book, :id, :book_name, :author_name, :issue_date, :product_display, :price, :status, :created_at, :updated_at
json.url book_url(book, format: :json)
