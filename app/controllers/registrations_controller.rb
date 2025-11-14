class RegistrationsController < Devise::RegistrationsController

  before_action :configure_permitted_parameters, only: [:create]

  def create
    build_resource(sign_up_params)

    resource.class.transaction do
      if resource.save
        @payment = Payment.new(
          email: params[:user][:email],
          token: params[:payment][:token],
          user_id: resource.id
        )

        unless @payment.valid?
          flash[:error] = "Please check payment information"
          resource.destroy
          clean_up_passwords(resource)
          return render :new
        end

        begin
          @payment.process_payment
          @payment.save
        rescue => e
          flash[:error] = e.message
          resource.destroy
          return render :new
        end

        if resource.active_for_authentication?
          set_flash_message :notice, :signed_up if is_flashing_format?
          sign_up(resource_name, resource)
          respond_with resource, location: after_sign_up_path_for(resource)
        else
          set_flash_message :notice, :"signed_up_but_#{resource.inactive_message}" if is_flashing_format?
          expire_data_after_sign_in!
          respond_with resource, location: after_inactive_sign_up_path_for(resource)
        end

      else
        clean_up_passwords(resource)
        set_minimum_password_length
        respond_with resource
      end
    end
  end

  protected

  def configure_permitted_parameters
    # Devise 4+ uses `permit` instead of `.for`
    devise_parameter_sanitizer.permit(:sign_up, keys: [:payment])
  end
end