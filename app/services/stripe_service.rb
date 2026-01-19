require 'stripe'
class StripeService
  class StripeService < StandardError; end

  def initialize(api_key: nil)
    @client = Stripe::StripeClient.new(api_key || ENV[:secret_key])
  end
  protected

  attr_reader :client
  def with_error_handling
    yield
  rescue Stripe::CardError => e
    raise StripeService, e.message
    
  end

end