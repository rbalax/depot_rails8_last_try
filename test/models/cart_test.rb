require "test_helper"

class CartTest < ActiveSupport::TestCase
  test "should add two unique products" do
    cart = Cart.create!
    product1 = products(:one)
    product2 = products(:pragprog)

    cart.add_product(product1).save!
    cart.add_product(product2).save!

    assert_equal 2, cart.line_items.count
    assert_equal 2, cart.products.count
  end

  test "should add duplicate products" do
    cart = Cart.create!
    product = products(:pragprog)

    cart.add_product(product).save!
    cart.add_product(product).save!

    assert_equal 1, cart.line_items.count
    assert_equal 1, cart.products.count
    assert_equal 2, cart.line_items.first.quantity
  end
end
