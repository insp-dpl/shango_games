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

  def create_customer(email: nil, name: nil, metadata: {}, user: nil)
    with_error_handling do
      if user
      params = {
        email: email,
        name: name,
        metadata: metadata
      }
      params[:metadata][:user_id] = user.id if user
      client.customers.create(params)
    end
  end
end