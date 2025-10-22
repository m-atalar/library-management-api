module Api
  module V1
    class LoansController < ApplicationController
      before_action :set_loan, only: [:show, :update, :destroy]

      # GET /api/v1/loans
      def index
        @loans = Loan.all
        render json: @loans, include: [:user, :book]
      end

      # GET /api/v1/loans/:id
      def show
        render json: @loan, include: [:user, :book]
      end

      # POST /api/v1/loans
      def create
        @loan = Loan.new(loan_params)

        if @loan.save
          render json: @loan, status: :created, include: [:user, :book]
        else
          render json: { errors: @loan.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # PATCH/PUT /api/v1/loans/:id
      def update
        if @loan.update(loan_params)
          render json: @loan, include: [:user, :book]
        else
          render json: { errors: @loan.errors.full_messages }, status: :unprocessable_entity
        end
      end

      # DELETE /api/v1/loans/:id
      def destroy
        @loan.destroy
        head :no_content
      end

      private

      def set_loan
        @loan = Loan.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render json: { error: 'Loan not found' }, status: :not_found
      end

      def loan_params
        params.require(:loan).permit(:user_id, :book_id, :borrow_date, :return_date, :due_date, :status)
      end
    end
  end
end
