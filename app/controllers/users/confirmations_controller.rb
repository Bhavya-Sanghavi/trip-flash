module Users
  class ConfirmationsController < Devise::ConfirmationsController
    rate_limit to: 3, within: 1.minute, only: [:create, :resend]

    before_action :set_pending_user, only: [:pending, :resend]

    def pending
    end

    def resend
      @pending_user.resend_confirmation_instructions

      redirect_to pending_user_confirmation_path, notice: 'Confirmation instructions have been resent.', status: :see_other
    end

    protected

    def after_confirmation_path_for(_resource_name, resource)
      if session[:pending_confirmation_user_id] == resource.id
        session.delete(:pending_confirmation_user_id)
      end

      new_user_confirmation_path
    end

    def after_resending_confirmation_instructions_path_for(_resource_name)
      pending_user_confirmation_path
    end

    private

    def set_pending_user
      @pending_user = User.customer.find_by(id: session[:pending_confirmation_user_id], confirmed_at: nil)

      unless @pending_user
        session.delete(:pending_confirmation_user_id)

        redirect_to new_user_confirmation_path
      end
    end
  end
end
