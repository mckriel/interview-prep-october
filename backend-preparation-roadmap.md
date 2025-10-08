# Backend Engineer Interview Preparation Roadmap

## 📋 Overview

This roadmap is based on 2024-2025 tech interview research and provides a comprehensive preparation plan for backend engineering positions. The format follows: **1 example with solution + 2 practice questions** per topic.

### Interview Process Structure
- **Phase 1 - Technical Assessment**: HackerRank/Qualified platform (30-60 minutes)
  - SQL/Database questions (see official assessment files)
  - HTTP/API knowledge questions  
  - Git workflow questions
  - Web programming concepts
- **Phase 2 - Live Coding**: Real-time algorithm problem solving with screenshare (15-60 minutes)
  - Array manipulation problems
  - Geometry problems (points, triangles, distances)
  - String processing
  - No IDE or debugger allowed
- **Focus Areas**: SQL/Databases, HTTP/APIs, Git, + Live Algorithm Coding
- **Common Pattern**: Mix of technical assessment + live coding rounds

**⚠️ Important Note**: Many initial assessments contain NO algorithm questions - these typically appear only in the live coding interview phase!

---

## 🗓️ 4-Week Preparation Timeline

### Week 1: Foundation Building
- **Days 1-2**: Official Assessment Practice (SQL, HTTP/API, Git)
- **Days 3-4**: Basic Algorithm Practice (Arrays, Strings, Hash Maps)
- **Days 5-7**: Live Coding Simulation & Review

### Week 2: Intermediate Concepts  
- **Days 1-2**: Advanced SQL & Database Design
- **Days 3-4**: System Design Fundamentals  
- **Days 5-7**: Medium Algorithm Problems + API Design

### Week 3: Advanced Topics & Integration
- **Days 1-3**: Complex System Design + Live Coding Practice
- **Days 4-5**: Geometry Problems + Concurrency Concepts
- **Days 6-7**: Full Mock Interviews (Assessment + Live Coding)

### Week 4: Final Preparation
- **Days 1-3**: Intensive live coding practice (timed, no IDE)
- **Days 4-5**: Review official assessment questions
- **Days 6-7**: Rest & light review before interview

---

## 1. SQL/Database Design Exercises

### 📚 **Example Question with Answer:**

**Question**: Design a database schema for a user-role permission system and write a query to find users with multiple roles.

**Tables:**
```sql
users (user_id, name, email, created_at)
roles (role_id, role_name, description)
user_roles (user_id, role_id, assigned_at)
```

**Answer:**
```sql
-- Schema Creation
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
    role_id INT PRIMARY KEY AUTO_INCREMENT,
    role_name VARCHAR(50) UNIQUE NOT NULL,
    description TEXT
);

CREATE TABLE user_roles (
    user_id INT,
    role_id INT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, role_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (role_id) REFERENCES roles(role_id)
);

-- Query: Find users with multiple roles
SELECT u.name, u.email, COUNT(ur.role_id) as role_count,
       GROUP_CONCAT(r.role_name) as roles
FROM users u
JOIN user_roles ur ON u.user_id = ur.user_id
JOIN roles r ON ur.role_id = r.role_id
GROUP BY u.user_id, u.name, u.email
HAVING COUNT(ur.role_id) > 1
ORDER BY role_count DESC;
```

**Key Learning Points:**
- Junction table for many-to-many relationships
- Composite primary key
- GROUP BY with HAVING for aggregation filtering
- JOIN operations across multiple tables

---

### 🏋️ **Practice Questions (Solve These Yourself):**

**Practice Question 1:**
You have an e-commerce database with these tables:
```
customers (customer_id, name, email, registration_date)
orders (order_id, customer_id, order_date, total_amount, status)
order_items (order_id, product_id, quantity, price)
products (product_id, name, category, price)
```

Write SQL queries to:
1. Find the top 5 customers by total order value in the last 6 months
2. Calculate the monthly revenue trend for the current year
3. Identify products that have never been ordered

**Practice Question 2:**
Design a database schema for a blog system with the following requirements:
- Users can create posts and comments
- Posts can have tags (many-to-many relationship)  
- Users can follow other users
- Track post views and likes

Then write queries to:
1. Find the most popular posts (by likes) from users that a specific user follows
2. Get all posts with their tag names and comment counts
3. Find users who haven't posted anything in the last 30 days but are still active (commented recently)

---

## 2. System Design Exercises

### 📚 **Example Question with Answer:**

**Question**: Design a URL shortener service (like bit.ly) that can handle 100M URLs per day.

**Answer:**

**1. Requirements Analysis:**
- Functional: Shorten URLs, redirect to original URLs, custom aliases (optional)
- Non-functional: 100M URLs/day (~1160 URLs/sec), 100:1 read/write ratio
- Scale: 100M writes/day, 10B reads/day, 5-year retention = 180B URLs total

**2. Capacity Estimation:**
- Storage: 180B URLs × 500 bytes = 90TB
- Bandwidth: Write 1160 URLs/sec × 500 bytes = 580 KB/s, Read 116K/sec × 500 bytes = 58 MB/s
- Memory (80/20 rule): 20% of daily reads cached = 2B × 500 bytes = 1TB

**3. System Design:**
```
[Client] → [Load Balancer] → [Web Servers] → [Cache Redis] 
                                ↓
                          [Application Logic]
                                ↓
                          [Database Master/Slave]
                                ↓
                          [Analytics/Monitoring]
```

**4. Database Schema:**
```sql
CREATE TABLE urls (
    short_url VARCHAR(7) PRIMARY KEY,
    long_url TEXT NOT NULL,
    created_at TIMESTAMP,
    expires_at TIMESTAMP,
    user_id INT,
    click_count INT DEFAULT 0
);

CREATE INDEX idx_user_id ON urls(user_id);
CREATE INDEX idx_expires_at ON urls(expires_at);
```

**5. Algorithm (Base62 Encoding):**
```python
def encode_url(id):
    chars = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
    base = len(chars)
    encoded = ""
    
    while id > 0:
        encoded = chars[id % base] + encoded
        id //= base
    
    return encoded.ljust(7, '0')  # 7-char codes
```

**6. Key Design Decisions:**
- **Database**: SQL for ACID compliance, Master-Slave for read scaling
- **Caching**: Redis for hot URLs (LRU eviction)
- **Load Balancing**: Consistent hashing for stateless web servers  
- **Analytics**: Separate service for click tracking (async)

---

### 🏋️ **Practice Questions (Solve These Yourself):**

**Practice Question 1: Chat/Messaging System**
Design a real-time messaging system like WhatsApp that supports:
- 1-on-1 and group chats
- 500M daily active users
- Message delivery confirmation
- Online/offline status
- Media sharing (images, files)

Consider: WebSocket connections, message queuing, data storage, notification system, and how to handle users across different devices.

**Practice Question 2: Content Delivery & Caching System**
Design a distributed caching system for a global video streaming service:
- 10M concurrent users worldwide
- Videos of different qualities (720p, 1080p, 4K)
- Smart caching based on geographic location and popularity
- Cache invalidation strategy
- CDN integration

Consider: Cache hierarchies (L1, L2, L3), cache eviction policies, geo-distributed architecture, and how to handle cache misses efficiently.

---

## 3. RESTful API Design Exercises

### 📚 **Example Question with Answer:**

**Question**: Design a RESTful API for a task management system with user authentication, task CRUD operations, and team collaboration features.

**Answer:**

**1. Base URL Structure:**
```
https://api.taskmanager.com/v1
```

**2. Authentication:**
```http
POST /auth/login
POST /auth/logout  
POST /auth/refresh
GET  /auth/me
```

**3. Core Endpoints:**

**Users:**
```http
GET    /users                    # List users (admin only)
GET    /users/{id}               # Get user profile
PUT    /users/{id}               # Update user profile  
DELETE /users/{id}               # Delete user (admin only)
```

**Tasks:**
```http
GET    /tasks                    # List tasks with filters
POST   /tasks                    # Create new task
GET    /tasks/{id}               # Get specific task
PUT    /tasks/{id}               # Update task
DELETE /tasks/{id}               # Delete task
PATCH  /tasks/{id}/status        # Update task status only
```

**Teams:**
```http
GET    /teams                    # List user's teams
POST   /teams                    # Create team
GET    /teams/{id}               # Get team details
PUT    /teams/{id}               # Update team
DELETE /teams/{id}               # Delete team
POST   /teams/{id}/members       # Add team member
DELETE /teams/{id}/members/{userId} # Remove member
```

**4. Request/Response Examples:**

**Create Task:**
```http
POST /tasks
Authorization: Bearer {token}
Content-Type: application/json

{
    "title": "Implement user authentication",
    "description": "Add JWT-based auth system",
    "priority": "high",
    "due_date": "2024-12-31T23:59:59Z",
    "assigned_to": 123,
    "team_id": 456,
    "tags": ["backend", "security"]
}

Response (201):
{
    "id": 789,
    "title": "Implement user authentication", 
    "description": "Add JWT-based auth system",
    "status": "pending",
    "priority": "high",
    "created_at": "2024-01-15T10:30:00Z",
    "updated_at": "2024-01-15T10:30:00Z",
    "due_date": "2024-12-31T23:59:59Z",
    "created_by": {
        "id": 100,
        "name": "John Doe"
    },
    "assigned_to": {
        "id": 123, 
        "name": "Jane Smith"
    },
    "team": {
        "id": 456,
        "name": "Backend Team"
    },
    "tags": ["backend", "security"]
}
```

**5. Error Handling:**
```http
{
    "error": {
        "code": "VALIDATION_ERROR",
        "message": "Request validation failed",
        "details": [
            {
                "field": "due_date",
                "message": "Due date must be in the future"
            }
        ]
    },
    "timestamp": "2024-01-15T10:30:00Z",
    "path": "/tasks"
}
```

**6. Status Codes:**
- 200: Success (GET, PUT)
- 201: Created (POST)
- 204: No Content (DELETE)  
- 400: Bad Request
- 401: Unauthorized
- 403: Forbidden
- 404: Not Found
- 409: Conflict
- 500: Internal Server Error

---

### 🏋️ **Practice Questions (Solve These Yourself):**

**Practice Question 1: E-commerce API**
Design a complete RESTful API for an e-commerce platform including:
- Product catalog with categories and search
- Shopping cart management
- Order processing and payment
- User reviews and ratings
- Inventory management
- Discount/coupon system

Define all endpoints, request/response schemas, authentication strategy, and error handling. Consider pagination, filtering, and rate limiting.

**Practice Question 2: Social Media API**  
Design a RESTful API for a social media platform like Twitter/X:
- User profiles and following/followers
- Post creation with media attachments
- Timeline feeds (home, user, trending)
- Comments and likes system
- Direct messaging
- Hashtag and mention functionality
- Content moderation

Include WebSocket endpoints for real-time features, proper authentication, and content delivery considerations.

---

## 4. Algorithm & Data Structure Exercises

### 📚 **Example Question with Answer:**

**Question**: Given an array of integers and a target sum, find all pairs of numbers that add up to the target. Return the pairs as indices.

**Input**: `nums = [2, 7, 11, 15, 3, 6]`, `target = 9`
**Output**: `[[0, 1], [4, 5]]` (because 2+7=9 and 3+6=9)

**Answer:**

**Approach 1: Brute Force - O(n²)**
```python
def find_pairs_brute_force(nums, target):
    pairs = []
    n = len(nums)
    
    for i in range(n):
        for j in range(i + 1, n):
            if nums[i] + nums[j] == target:
                pairs.append([i, j])
    
    return pairs
```

**Approach 2: Hash Map - O(n)**
```python
def find_pairs_optimized(nums, target):
    pairs = []
    seen = {}  # value -> index mapping
    
    for i, num in enumerate(nums):
        complement = target - num
        
        if complement in seen:
            pairs.append([seen[complement], i])
        
        # Store current number and its index
        # Handle duplicates by storing in a list
        if num not in seen:
            seen[num] = i
        else:
            # If we want to handle multiple occurrences
            if isinstance(seen[num], list):
                seen[num].append(i)
            else:
                seen[num] = [seen[num], i]
    
    return pairs

# Test
nums = [2, 7, 11, 15, 3, 6]
target = 9
print(find_pairs_optimized(nums, target))  # [[0, 1], [4, 5]]
```

**Edge Cases to Consider:**
```python
def find_pairs_robust(nums, target):
    if not nums or len(nums) < 2:
        return []
    
    pairs = []
    seen = {}
    
    for i, num in enumerate(nums):
        complement = target - num
        
        if complement in seen:
            pairs.append([seen[complement], i])
        
        seen[num] = i
    
    return pairs

# Test edge cases
print(find_pairs_robust([], 5))          # []
print(find_pairs_robust([1], 5))         # []
print(find_pairs_robust([2, 2], 4))      # [[0, 1]]
print(find_pairs_robust([1, 2, 3], 10))  # []
```

**Time Complexity**: O(n)  
**Space Complexity**: O(n)  
**Key Learning**: Hash map for O(1) lookups, handling edge cases, considering duplicate values.

---

### 🏋️ **Practice Questions (Solve These Yourself):**

**Practice Question 1: Merge Intervals**
Given an array of intervals where intervals[i] = [start_i, end_i], merge all overlapping intervals and return an array of non-overlapping intervals.

Examples:
- Input: `[[1,3],[2,6],[8,10],[15,18]]`
- Output: `[[1,6],[8,10],[15,18]]`

- Input: `[[1,4],[4,5]]` 
- Output: `[[1,5]]`

Consider edge cases like: empty array, single interval, all intervals overlap, no overlaps, touching intervals.

**Practice Question 2: Binary Tree Level Order Traversal** 
Given the root of a binary tree, return the level order traversal of its nodes' values (i.e., from left to right, level by level).

Example:
```
Input:     3
         /   \
        9     20
             /  \
            15   7

Output: [[3], [9, 20], [15, 7]]
```

Return an array of arrays where each sub-array contains the values of nodes at that level. Handle edge cases like empty tree, single node, unbalanced trees.

---

## 5. Backend Logic & Business Implementation

### 📚 **Example Question with Answer:**

**Question**: Implement an inventory management system for an e-commerce platform. Handle concurrent order processing, stock updates, and reservation logic.

**Requirements:**
- Track product inventory levels
- Reserve items during order processing
- Handle concurrent orders for the same product
- Auto-release expired reservations
- Prevent overselling

**Answer:**

```python
import threading
import time
from datetime import datetime, timedelta
from dataclasses import dataclass
from typing import Dict, Optional
from enum import Enum

class ReservationStatus(Enum):
    ACTIVE = "active"
    CONFIRMED = "confirmed" 
    EXPIRED = "expired"
    CANCELLED = "cancelled"

@dataclass
class Reservation:
    reservation_id: str
    product_id: str
    quantity: int
    expires_at: datetime
    status: ReservationStatus
    order_id: Optional[str] = None

class InventoryManager:
    def __init__(self):
        self._stock = {}  # product_id -> available_quantity
        self._reserved = {}  # product_id -> reserved_quantity  
        self._reservations = {}  # reservation_id -> Reservation
        self._lock = threading.RLock()  # Reentrant lock for nested calls
        
    def add_stock(self, product_id: str, quantity: int) -> bool:
        """Add stock for a product"""
        if quantity < 0:
            return False
            
        with self._lock:
            self._stock[product_id] = self._stock.get(product_id, 0) + quantity
            return True
    
    def get_available_stock(self, product_id: str) -> int:
        """Get available stock (total - reserved)"""
        with self._lock:
            total = self._stock.get(product_id, 0)
            reserved = self._reserved.get(product_id, 0)
            return max(0, total - reserved)
    
    def reserve_stock(self, product_id: str, quantity: int, 
                     reservation_minutes: int = 15) -> Optional[str]:
        """Reserve stock for a limited time"""
        if quantity <= 0:
            return None
            
        with self._lock:
            available = self.get_available_stock(product_id)
            
            if available < quantity:
                return False  # Insufficient stock
            
            # Create reservation
            reservation_id = f"res_{int(time.time())}_{product_id}"
            expires_at = datetime.now() + timedelta(minutes=reservation_minutes)
            
            reservation = Reservation(
                reservation_id=reservation_id,
                product_id=product_id,
                quantity=quantity,
                expires_at=expires_at,
                status=ReservationStatus.ACTIVE
            )
            
            # Update reserved quantities
            self._reserved[product_id] = self._reserved.get(product_id, 0) + quantity
            self._reservations[reservation_id] = reservation
            
            return reservation_id
    
    def confirm_reservation(self, reservation_id: str, order_id: str) -> bool:
        """Confirm reservation and reduce actual stock"""
        with self._lock:
            reservation = self._reservations.get(reservation_id)
            
            if not reservation or reservation.status != ReservationStatus.ACTIVE:
                return False
                
            if datetime.now() > reservation.expires_at:
                self._release_reservation(reservation_id)
                return False
            
            # Confirm the reservation
            reservation.status = ReservationStatus.CONFIRMED
            reservation.order_id = order_id
            
            # Reduce actual stock
            product_id = reservation.product_id
            quantity = reservation.quantity
            
            self._stock[product_id] -= quantity
            self._reserved[product_id] -= quantity
            
            return True
    
    def cancel_reservation(self, reservation_id: str) -> bool:
        """Cancel a reservation and release stock"""
        with self._lock:
            return self._release_reservation(reservation_id)
    
    def _release_reservation(self, reservation_id: str) -> bool:
        """Internal method to release reservation"""
        reservation = self._reservations.get(reservation_id)
        
        if not reservation or reservation.status in [ReservationStatus.CONFIRMED, 
                                                    ReservationStatus.CANCELLED]:
            return False
        
        # Release reserved stock
        product_id = reservation.product_id
        quantity = reservation.quantity
        
        self._reserved[product_id] = max(0, self._reserved.get(product_id, 0) - quantity)
        reservation.status = ReservationStatus.CANCELLED
        
        return True
    
    def cleanup_expired_reservations(self):
        """Clean up expired reservations (run periodically)"""
        with self._lock:
            current_time = datetime.now()
            expired_reservations = []
            
            for res_id, reservation in self._reservations.items():
                if (reservation.status == ReservationStatus.ACTIVE and 
                    current_time > reservation.expires_at):
                    expired_reservations.append(res_id)
            
            for res_id in expired_reservations:
                self._release_reservation(res_id)
                self._reservations[res_id].status = ReservationStatus.EXPIRED

# Usage example and testing
def test_inventory_system():
    inventory = InventoryManager()
    
    # Add stock
    inventory.add_stock("laptop_123", 10)
    print(f"Available stock: {inventory.get_available_stock('laptop_123')}")  # 10
    
    # Reserve stock
    reservation1 = inventory.reserve_stock("laptop_123", 3)
    reservation2 = inventory.reserve_stock("laptop_123", 2)
    
    print(f"After reservations: {inventory.get_available_stock('laptop_123')}")  # 5
    
    # Confirm one reservation
    success = inventory.confirm_reservation(reservation1, "order_001")
    print(f"Confirmation successful: {success}")  # True
    print(f"After confirmation: {inventory.get_available_stock('laptop_123')}")  # 5 (2 still reserved)
    
    # Cancel the other reservation
    inventory.cancel_reservation(reservation2)
    print(f"After cancellation: {inventory.get_available_stock('laptop_123')}")  # 7

if __name__ == "__main__":
    test_inventory_system()
```

**Key Learning Points:**
- Thread-safe operations using locks
- Business logic with state management
- Time-based reservations with expiration
- Atomic operations to prevent race conditions
- Error handling for edge cases

---

### 🏋️ **Practice Questions (Solve These Yourself):**

**Practice Question 1: Rate Limiting System**
Implement a distributed rate limiting system that:
- Supports multiple rate limiting algorithms (sliding window, token bucket, fixed window)
- Handles different limits per user/API key (e.g., 100 requests/minute, 1000 requests/hour)
- Works across multiple server instances
- Provides clear error responses when limits are exceeded
- Supports different rate limits for different API endpoints

Consider: Redis for distributed state, different time windows, burst handling, and graceful degradation.

**Practice Question 2: Event-Driven Order Processing**
Design and implement an order processing pipeline that:
- Handles order creation, payment processing, inventory reservation, and fulfillment
- Uses event-driven architecture with message queues
- Implements saga pattern for distributed transactions
- Handles failures and rollbacks gracefully (e.g., payment fails after inventory reserved)
- Sends notifications at each step
- Maintains order state consistency across services

Consider: Message queuing, retry mechanisms, dead letter queues, idempotency, and monitoring/logging.

---

## 📝 Practice Schedule

### Daily Practice Format (1.5-2 hours)
1. **Warm-up** (15 minutes): Review previous day's solutions
2. **Timed Practice** (45 minutes): Solve 1-2 problems from different categories
3. **Review & Analysis** (30 minutes): Analyze solutions, optimize complexity
4. **Mock Interview** (15 minutes): Explain solution out loud

### Weekly Milestones
- **Week 1**: Complete all example solutions, attempt 50% of practice questions
- **Week 2**: Complete 75% of practice questions, focus on weak areas  
- **Week 3**: Complete all questions, practice with strict time limits
- **Week 4**: Mock interviews, review, and final preparation

---

## 🎯 Key Success Factors

### Technical Interview Tips
1. **Communicate Clearly**: Explain your thought process throughout
2. **Start Simple**: Begin with brute force, then optimize
3. **Handle Edge Cases**: Always consider empty inputs, nulls, and boundaries
4. **Test Your Code**: Walk through examples and edge cases
5. **Time Management**: Spend 25% planning, 50% coding, 25% testing

### Common Pitfalls to Avoid
- Jumping into coding without understanding requirements
- Not asking clarifying questions
- Ignoring performance considerations
- Poor variable naming and code structure
- Not testing the solution thoroughly

### Final Week Checklist
- [ ] Completed all example questions and understand solutions
- [ ] Attempted all practice questions at least once
- [ ] Can explain solutions clearly within time limits
- [ ] Comfortable with live coding environment
- [ ] Reviewed the company's values and culture
- [ ] Prepared questions about the company and the role

---

## 📁 Common Assessment Question Types

### Typical Assessment Areas:

#### 1. **SQL/Database Questions**
- Comprehensive SQL questions with multiple choice answers
- Topics covered:
  - Basic SQL syntax and queries
  - JOINs and subqueries  
  - Aggregation functions (GROUP BY, HAVING, COUNT, SUM)
  - Database normalization principles
  - ER diagram to schema conversion
  - Database indexing concepts
- **Key Focus**: Production tracking, e-commerce, or business domain modeling

#### 2. **Web/Mobile Programming**
- Backend-focused questions covering:
  - **HTTP & Request/Response lifecycle**
  - **HTTP status codes (401, 4xx, 5xx)**
  - **API Authentication (JWT tokens)**
  - **RESTful API design principles**
  - **JSON/AJAX concepts**
  - **HTTP verbs and idempotency**
- **Critical Topics**: Token-based auth, statelessness, cURL, safe HTTP methods

#### 3. **Git Version Control**
- Git workflow questions covering:
  - Branch management (create, merge, delete, rename)
  - Staging and unstaging files
  - Git stash for temporary saves
  - Remote repository operations (fetch vs pull)
  - Git hooks and workflows
  - Commit management and amendments

#### 4. **Supporting Materials**
- ER diagrams for database schema design
- Visual references for system design concepts

### How to Use Practice Questions:

1. **Week 1 Baseline**: Take practice questions as diagnostic tests
2. **Daily Practice**: Review 3-5 questions from relevant category  
3. **Week 4 Final**: Retake all questions to measure improvement
4. **Pattern Recognition**: Practice questions reveal common formats and complexity levels

### Key Insights from Common Assessments:
- **SQL Focus**: Heavy emphasis on complex JOINs, aggregation, and schema design
- **HTTP/API Knowledge**: Detailed understanding of REST principles and authentication
- **Practical Application**: Questions test real-world scenarios, not just theoretical knowledge
- **Multiple Choice Format**: Expect precise terminology and concept definitions

---

## 📚 Additional Resources

### **Your Complete Preparation Files:**
- **Main Roadmap**: `backend-preparation-roadmap.md` (this file)
- **Practice Assessment Questions**: `assessment-questions/` directory (if available)
- **Live Coding Algorithms**: `live-coding-algorithms.md` (algorithm practice with common questions)

### **External Practice Platforms:**
- **SQL Practice**: SQLBolt, HackerRank SQL Domain, LeetCode Database  
- **Algorithm Practice**: LeetCode (focus on Easy-Medium), HackerRank, CodeSignal
- **Live Coding Practice**: Pramp (no IDE mode), CodeSignal Live Interview
- **System Design**: System Design Interview books, High Scalability blog
- **API Design**: REST API Design Best Practices
- **Mock Interviews**: Pramp, InterviewBit, Interviewing.io

**Good luck with your backend engineer interview preparation! 🚀**