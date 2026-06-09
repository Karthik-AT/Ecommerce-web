package com.ecommerce.entity;

public class CartProduct {
    private Product product;
    private int quantity;
    private double price;
    private String size;

    public CartProduct() {
    }

    public CartProduct(Product product, int quantity, double price, String size) {
        this.product = product;
        this.quantity = quantity;
        this.price = price;
        this.size = size;
    }

    public Product getProduct() {
        return product;
    }

    public void setProduct(Product product) {
        this.product = product;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getSize() {
        return size;
    }

    public void setSize(String size) {
        this.size = size;
    }

    @Override
    public String toString() {
        return "CartProduct{" +
                ", product=" + product +
                ", quantity=" + quantity +
                ", price=" + price +
                ", size='" + size + '\'' +
                '}';
    }
}
