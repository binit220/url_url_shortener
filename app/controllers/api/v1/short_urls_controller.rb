module Api
  module V1
    class ShortUrlsController < ApplicationController
  
      before_action :authenticate_api!
  
  
      def create
        @url = Url.find_or_initialize_by(long_url: params.require(:long_url))
        @url.save!
          render json: { short_url: @url.short_url(request.base_url), long_url: @url.long_url }, status: :created
        rescue ActionController::ParameterMissing => e
          render json: { error: e.message }, status: :bad_request
      end
  
  
      private
  
  
      def authenticate_api!
        token = request.headers['Authorization']&.split(' ')&.last
        head :unauthorized and return unless token && ApiKey.exists?(token: token)
      end
    end
  end
end