Develop a Flutter-base Smart Inventory & Stock Replenishment App that enables
businesses to track stock levels, manage product inventory, receive low-stock alerts, and
automate restocking decisions with offline-first support and synchronized data updates.
Small retail stores, labs, and campus facilities often rely on manual registers or spreadsheets to
manage inventory. This leads to:
● Stock shortages due to delayed tracking
● Overstocking due to lack of demand visibility
● Errors in manual record-keeping
● No real-time insights into stock movement
To improve efficiency, a mobile solution is needed that allows users to track inventory, log
stock usage, monitor levels, and receive intelligent alerts for restocking, even in offline
environments.
Design and implement a mobile application that:
● Maintains a digital inventory of products
● Tracks stock addition and consumption
● Alerts users when stock reaches minimum threshold
● Provides insights into stock usage patterns
● Supports offline operations with seamless synchronization
Functional Requirements
1. Product Management Module
● Add/Edit/Delete products with:
o Product Name
o Category
o Quantity Available
o Minimum Threshold Level

2. Stock Update Module
● Record:
o Stock In (New items added)
o Stock Out (Items used/sold)
● Automatically update current stock
3. Low Stock Alert System
● Trigger alert when:
o Quantity ≤ Minimum Threshold
● Display warning in dashboard
4. Inventory Dashboard
● Show:
o Total products
o Low stock items
o Recently updated items
● Visual indicators (Normal / Low / Critical stock)
5. Stock History & Logs
● Maintain history of:
o Stock additions
o Stock consumption
● Display date/time and quantity changes
6. Search & Filter Module
● Search products by name
● Filter by:
o Category
o Stock status (Available / Low / Out of stock)

7. Offline Functionality
● Allow stock updates without internet
● Store changes locally
● Sync with backend when online
8. Validation & Error Handling
● Prevent negative stock values
● Validate inputs (no empty or invalid entries)
● Display meaningful error messagesTechnical Requirements
● Framework: Flutter
● State Management: Provider / Riverpod / Bloc
● Local Storage: Hive / SQLite
● Optional Backend: Firebase / REST API
● Modular architecture (Product, Stock, Dashboard modules)
● Clean and maintainable code
UI/UX Requirements
Design a minimum of five screens:
1. Product Management Screen
2. Stock Update Screen
3. Inventory Dashboard Screen
4. Stock History Screen
5. Search & Filter Screen
● Use color indicators for stock levels
● Ensure easy navigation and usability
● Provide instant feedback for stock updates
GitHub Requirement
● Maintain a public GitHub repository
● Minimum 4 commits:
1. Project Initialization
2. UI Development
3. Core Logic (Inventory + Stock Updates)
4. Offline Storage & Final Integration