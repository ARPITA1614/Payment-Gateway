class PaymentsController < ApplicationController
  def checkout
    product = Product.find(params[:product_id])

    session = Stripe::Checkout::Session.create(
      payment_method_types: ['card'],
      line_items: [{
        price_data: {
          currency: 'inr',
          product_data: {
            name: product.name
          },
          unit_amount: product.price
        },
        quantity: 1
      }],
      mode: 'payment',
      success_url: root_url + "?success=true",
      cancel_url: root_url + "?canceled=true"
    )

    redirect_to session.url, allow_other_host: true
  end
end