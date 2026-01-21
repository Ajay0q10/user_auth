class MobilesController < ApplicationController

validate do |name|
    error.add(:name, "must start with capital letter") unless name =~ /\A[A-Z]/

 
validates :term_of_services, acceptance: true
validates :email, confirmation: true
validates :price, greater_than: 0
validates :price,  comparison: { greater_than: :discount_price }
validates :email inclusion: { in: %w[example.com example.org] }
validates :email, exclusion: { in: %w[admin superuser support] }



end
