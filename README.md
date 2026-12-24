# tokopupuksa

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

An application designed to assist Toko Setia Abadi in recording fertilizer sales, managing inventory, and generating sales reports.

📖 Background

Manual recording of sales and inventory is prone to calculation errors, makes retrieving past records difficult, and slows down the report-generation process. This project was developed to make these processes faster, more organized, and more accurate.

✨ Features
User login for administrators and cashiers
Fertilizer data: add, edit, delete, and search for products
Customer and supplier data
Sales transactions with automatic calculation of totals and change
Inventory management: stock decreases upon sale and increases upon purchase
Transaction receipt printing
Daily, monthly, and annual sales reports
🛠️ Technologies
Component	Technology
Language	[e.g., PHP 8]
Framework	[e.g., Laravel / CodeIgniter / none]
Database	[e.g., MySQL]
Frontend	[e.g., Bootstrap 5]
🗂️ Data Schema
Table	Content
users	Administrator and cashier accounts
pupuk (fertilizers)	Name, type, unit, price, stock
pelanggan (customers)	Buyer information
pemasok (suppliers)	Fertilizer supplier information
penjualan (sales)	Date, customer, cashier, total
detail_penjualan (sales_details)	Fertilizer, quantity, price, subtotal
