class UserProfile < ApplicationRecord

before_save :downcase_email
before_create :assign_default_role
after_create :send_welcome_email
before_validation :strip_whitespace
before_validation :ensure_name
after_validation :log_errors
around_save :log_save
around_create :log_creation
before_update :log_update
before_destroy :check_count
after_destroy :log_deletion







private

def log_deletion
    rails.logger.info "deleted user profile with email #{email}"
end


def check_count
    if user_profiles.count <=1
        rails.logger.info "cannot delete the last user profile"
        throw(:abort)
    end
    rails.logger.info "deleting user profile with email #{email}"
end



def log_update
    if role.changed?
        rails.logger.info "changed role to #{role}"
    end
end



def log_creation
    rails.logger.info "creating user with email #{email}"
    yield
    rails.logger.info "user with email #{email} created successfully"
end



def log_save
    rails.logger.info "saving user with email #{email}"
    yield
    rails.logger.info "user with email #{email} saved successfully"
end



def log_errors
    if errors.any?
        rails.logger.info "validation failed #{errors.full_messages.join(", ")}"
    end
end


def ensure_name
    if name.blank?
        self.name =email
    end
end



def downcase_email
    self.email = email.downcase if email.present?
end

def assign_default_role
    self.role = "user"
end

def send_welcome_email
    UserMailer.welcome_email(self).deliver_later
end

def strip_whitespace
    self.name = name.strip 
end

end
