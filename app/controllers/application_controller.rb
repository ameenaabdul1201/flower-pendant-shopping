class ApplicationController < ActionController::Base
    def after_sign_in_path_for(resource)
        if current_user.admin_user == true
            admin_home_path
        else
            items_path
        end
    end
end
