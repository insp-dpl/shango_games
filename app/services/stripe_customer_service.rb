class StripeCustomerService < StripeService
  def list_customers(limit: 15, starting_after: nil)
    with_error_handling do
      params = { limit: limit }
      params[:starting_after] = starting_after if starting_after
      client.customers.list(params)
    end
  end

  def retrieve_customer(customer_id)
    with_error_handling do
      client.customers.retrieve(customer_id, {})
    end
  end

  
end