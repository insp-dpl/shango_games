require "stripe"

Stripe.api_version = "2023-02-28"
Stripe.max_network_retries = 2
# Set log level based on environment
#Sripe.log_level = Rails.env.production? ? Stripe::LEVEL_INFO : Stripe::LEVEL_DEBUG