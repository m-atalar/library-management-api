module Api
  module V1
    class BooksController < ApplicationController
      before_action :set_book, only: [:show, :update, :destroy]

      # GET /api/v1/books
      def index
        @books = Book.all
        render json: @books, include: [:authors, :categories]
      end

      # GET /api/v1/books/:id
      def show
        render json: @book, include: [:authors, :categories, :loans]
      end

      # POST /api/v1/books
      def create
        @book = Book.new(book_params)

        if @book.save
          render json: @book, status: :created, include: [:authors, :categories]
        else
          render json: { errors: @book.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PATCH/PUT /api/v1/books/:id
      def update
        if @book.update(book_params)
          render json: @book, include: [:authors, :categories]
        else
          render json: { errors: @book.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/books/:id
      def destroy
        @book.destroy
        head :no_content
      end

      private

      def set_book
        @book = Book.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: 'Book not found' }, status: :not_found
      end

      def book_params
        params.require(:book).permit(:title, :isbn, :published_date, :description, author_ids: [], category_ids: [])
      end
    end
  end
end
