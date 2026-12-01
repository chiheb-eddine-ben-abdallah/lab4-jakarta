# Lab 4: Database Layer with JPA (Jakarta EE)

Refactored the Northline Supply Co. catalog application from Lab 3 to use **Jakarta Persistence (JPA / Hibernate)** backed by an **H2 database** (`java:jboss/datasources/CatalogDS`) on WildFly 42.

## What Was Implemented

- **Persistence Configuration & Seed Data**
  - `src/main/resources/META-INF/persistence.xml` (`catalogPU`, `JTA`, `java:jboss/datasources/CatalogDS`, `hibernate.hbm2ddl.auto=create`, `hibernate.show_sql=true`)
  - `src/main/resources/import.sql` seeding 6 products (including 3D `.glb` model URLs) and 3 sample reviews
- **JPA Entities (`com.course.catalog.model`)**
  - `Product` (`products`), `Customer` (`customers`), `Order` (`orders`), `OrderItem` (`order_items`), and `Review` (`reviews`)
- **Repositories (`com.course.catalog.repository`)**
  - `ProductRepository` (`findById` with `LEFT JOIN FETCH p.reviews`, `findAll`, `findByCategory`, `findByPriceBelow`, `save`)
  - `OrderRepository` (`save`, `findByCustomer`)
- **Services & Views**
  - `ProductService` and `OrderService` wired to `ProductRepository` and `OrderRepository`
  - `product-detail.jsp` updated to display **Customer Reviews**

## Running Locally

1. Configure an H2 datasource in WildFly with JNDI name `java:jboss/datasources/CatalogDS`.
2. Build with Maven:
   ```bash
   ./mvnw clean package -DskipTests
   ```
3. Deploy to WildFly 42 and visit:
   - `http://localhost:8080/jakartaee-course-1.0-SNAPSHOT/catalog/products`
