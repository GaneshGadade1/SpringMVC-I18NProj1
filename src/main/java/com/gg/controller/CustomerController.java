package com.gg.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import com.gg.model.Customer;

import jakarta.servlet.http.HttpSession;

@Controller
public class CustomerController
{

    @GetMapping("/")
    public String showCustomerForm() 
    {
        return "welcome"; // your form page
    }

    @PostMapping("/repo")
    public String customerDetail(@ModelAttribute Customer cust, Model model, HttpSession session) 
    {
        model.addAttribute("cust", cust);
        session.setAttribute("cust", cust); // store customer in session
        return "show_customer_info";
    }

    // Handle GET requests for language switching
    @GetMapping("/repo")
    public String customerDetailGet(@RequestParam(value="lang", required=false) String lang,
                                    Model model, HttpSession session) {
        Customer cust = (Customer) session.getAttribute("cust");
        if (cust != null) {
            model.addAttribute("cust", cust); // add stored customer back to model
        }
        return "show_customer_info";
    }
}
