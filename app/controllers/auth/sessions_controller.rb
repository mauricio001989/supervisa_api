# frozen_string_literal: true

module Auth
  class SessionsController < DeviseTokenAuth::SessionsController
    protected

    def render_create_success
      render json: UserSerializer.new(@resource).as_json
    end
  end
end
