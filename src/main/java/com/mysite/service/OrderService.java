package com.mysite.service;

import com.mysite.domain.*;
import com.mysite.repository.OrderRepository;
import com.mysite.repository.ProductRepository;
import com.mysite.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Service
@Transactional
public class OrderService {
    @Autowired
    private OrderRepository orderRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private ProductRepository productRepository;

    public List<Order> getAllOrders() {
        return orderRepository.findAll();
    }

    public List<Order> getOrdersByUser(User user) {
        return orderRepository.findByUser(user);
    }

    public Optional<Order> getOrderById(Long id) {
        return orderRepository.findById(id);
    }

    public Order createOrder(User user, List<OrderItem> items) {
        Order order = new Order(user);
        
        for (OrderItem item : items) {
            Product product = productRepository.findById(item.getProduct().getId())
                    .orElseThrow(() -> new RuntimeException("Товар не найден"));
            
            if (product.getStock() < item.getQuantity()) {
                throw new RuntimeException("Недостаточно товара на складе: " + product.getName());
            }
            
            product.setStock(product.getStock() - item.getQuantity());
            productRepository.save(product);
            
            item.setOrder(order);
            item.setProduct(product);
            item.setPrice(product.getPrice());
            order.getItems().add(item);
        }
        
        return orderRepository.save(order);
    }

    public Order updateOrderStatus(Long id, OrderStatus status) {
        Order order = orderRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Заказ не найден"));
        order.setStatus(status);
        return orderRepository.save(order);
    }

    public void deleteOrder(Long id) {
        orderRepository.deleteById(id);
    }
}

