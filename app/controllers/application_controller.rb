class ApplicationController < ActionController::API
  before_action :authorize_request

  private

  def authorize_request
    header = request.headers['Authorization']
    token = header.split(' ').last if header.present?

    if token.blank?
      render json: { errors: 'Missing token' }, status: :unauthorized
      return
    end

    begin
      decoded = JsonWebToken.decode(token)

      if decoded.nil? || decoded['user_id'].nil?
        render json: { errors: 'Invalid token' }, status: :unauthorized
        return
      end

      @current_user = User.find(decoded['user_id'])
    rescue ActiveRecord::RecordNotFound
      render json: { errors: 'User not found' }, status: :unauthorized
    rescue JWT::DecodeError, JWT::ExpiredSignature
      render json: { errors: 'Invalid or expired token' }, status: :unauthorized
    end
  end
end