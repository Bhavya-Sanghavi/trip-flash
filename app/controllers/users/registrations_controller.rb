module Users
  class RegistrationsController < Devise::RegistrationsController
    before_action :configure_sign_up_params, only: :create

    protected

    def after_inactive_sign_up_path_for(_resource)
      session[:pending_confirmation_user_id] = resource.id

      pending_user_confirmation_path
    end

    private

    def configure_sign_up_params
      devise_parameter_sanitizer.permit(:sign_up, keys: [:name])
    end
  end
end
