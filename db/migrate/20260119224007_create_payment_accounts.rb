class CreatePaymentAccounts < ActiveRecord::Migration[7.1]
  def change
    create_table :payment_accounts do |t|
      t.references :user, null: false, foreign_key: true
      t.string :provider
      t.string :external_id
      t.jsonb :data

      t.timestamps
    end
  end
end
