module Api
  module V1
    class ScreeningsController < ApplicationController

      def create
        result = ScreeningService.new(screening_params).call
        render json: result, status: :ok
      rescue => e
        render json: { error: e.message }, status: :unprocessable_entity
      end

      private

      def screening_params
        params.permit(
          :tool,
          :id,
          :title,
          :content,
          references: [],
          authors: [:name, :email]
        )
      end
    end
  end
end