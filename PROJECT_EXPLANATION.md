# Project Architecture & Logic Explanation: JSP E-commerce Website

This document provides a technical explanation of how the JSP/Servlet E-commerce web application works, the technology stack it uses, and the primary patterns, methods, and algorithms implemented in the code.

---

## 1. System Architecture & Workflow

The application follows the classic **Model-View-Controller (MVC)** architectural design pattern, which decouples the user interface, routing logic, and database operations.

```mermaid
graph TD
    Client[Browser / Client] <-->|HTTP Request / Response| Controller[Controller: Servlets]
    Controller <-->|Calls Methods & Mapped Objects| Model[Model: Entities & DAOs]
    Model <-->|JDBC Queries / Updates| Database[(MySQL Database)]
    Controller -->|Forwards Data / Attributes| View[View: JSP Pages]
    View -->|HTML Rendering| Client
```

### Flow of a Request (e.g., Viewing a Product)
1. **Request:** The user clicks a product on `shop.jsp`. The browser sends an HTTP `GET` request to the path `/product-detail?id=5`.
2. **Controller Processing:** The request is caught by the `ProductDetail` servlet (annotated/mapped in `web.xml`). It extracts the product ID using `request.getParameter("id")`.
3. **Database Access:** The servlet instantiates `ProductDao` and calls `productDao.getProduct(id)`.
4. **JDBC Query:** `ProductDao` connects to the MySQL database via JDBC, runs the query `SELECT * FROM product WHERE product_id = ?`, retrieves the matching record, maps it into a Java `Product` object (Entity), and returns it.
5. **View Rendering:** The servlet attaches the `Product` object to the request context using `request.setAttribute("detail", product)` and forwards the request to the `product-detail.jsp` template.
6. **Response:** The JSP page reads the product details using JSP Expression Language (EL) (e.g., `${detail.name}`) and renders the final HTML back to the user's browser.

---

## 2. Technology Stack & Core Tools

The project is built on the following technologies:

| Layer | Technology | Purpose |
| :--- | :--- | :--- |
| **Backend Core** | Java (JDK 17+) | Core programming language for logic and controllers. |
| **Web Container** | Java Servlets & JSP | Handles web routing, HTTP session management, and HTML page templating. |
| **Application Server** | Apache Tomcat 9 | Server container hosting the Java web application and processing requests. |
| **Database** | MySQL Server 8 | Relational database to persist users, products, categories, and orders. |
| **Database Connectivity** | JDBC & MySQL Connector/J | Provides database connection APIs and query execution from Java. |
| **Build & Dependencies** | Apache Maven | Automates project compilation, packaging into a `.war` file, and manages external libraries (JSTL, MySQL Connector). |
| **Frontend** | Bootstrap 4, HTML5, CSS3, JS | Controls the responsive layout, styling, grid system, and micro-interactions. |

---

## 3. Key Methods & Algorithmic Logic

The codebase uses specific software design patterns, SQL operations, and algorithms to handle e-commerce workflows:

### A. Pagination Algorithm (Optimizing Database Performance)
To avoid loading all products at once, which slows down the page, a **database-level pagination algorithm** is implemented in `ProductDao.java` under `get12ProductsOfPage(int index)`:
* **Algorithm/Formula:** `Offset = (PageIndex - 1) * Limit`
* **Query Implementation:**
  ```sql
  SELECT * FROM product 
  WHERE product_is_deleted = false 
  ORDER BY product_id ASC 
  LIMIT <Offset>, 12;
  ```
* **Why it matters:** It only loads 12 products per request, drastically reducing server memory overhead and database response time.

### B. Substring Search Matching
Searching for products uses SQL pattern-matching:
* **Method:** `ProductDao.searchProduct(String keyword)`
* **Query:**
  ```sql
  SELECT * FROM product 
  WHERE product_name LIKE '%<keyword>%' 
  AND product_is_deleted = false;
  ```
* **Why it matters:** The `%` wildcards allow partial text matching, so searching for "shirt" matches "Casual Cotton Shirt", "Designer T-Shirt", etc.

### C. Base64 Binary Image Encoding (BLOB to Inline Data URIs)
Instead of serving files from the server's hard drive, the project stores product and profile images directly inside MySQL as binary BLOB (Binary Large Object) columns.
1. **Database Extraction:** The DAO retrieves the image stream from the database:
   ```java
   InputStream inputStream = blob.getBinaryStream();
   ```
2. **Base64 Encoding:** The bytes are converted into an ASCII Base64 string in `AccountDao.java` and `ProductDao.java`:
   ```java
   byte[] imageBytes = byteArrayOutputStream.toByteArray();
   return Base64.getEncoder().encodeToString(imageBytes);
   ```
3. **Frontend Rendering:** The JSP page displays the image directly inside the standard HTML `<img>` tag without an external file path:
   ```html
   <img src="data:image/jpeg;base64,${product.base64Image}" />
   ```

### D. Session Management & Auth Verification
State preservation uses **HTTP Session persistence** to handle shopping carts and user login states since HTTP is stateless:
* **User Authentication:** When a user logs in, their validated credentials create a session attribute:
  ```java
  HttpSession session = request.getSession();
  session.setAttribute("account", account);
  ```
* **Authorization Checks:** Admins and sellers are authorized by validating these session flags before exposing administrative controls (`AdminDashboardControl.java`):
  ```java
  Account account = (Account) session.getAttribute("account");
  if (account != null && account.getIsAdmin() == 1) {
      // Allow access to dashboard
  } else {
      // Redirect to home/login
  }
  ```

### E. Inventory Management & Order Transactions
*   **Soft Deletes:** Deleting a product doesn't erase it from the table. It sets `product_is_deleted = true`. This prevents foreign key violations in old orders containing that product.
*   **Atomic Inventory Updates:** During checkout, the application decrements product inventory to match purchase quantities:
    ```sql
    UPDATE product SET product_amount = product_amount - ? WHERE product_id = ?
    ```
