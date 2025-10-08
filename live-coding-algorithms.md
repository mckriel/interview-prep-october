# Live Coding Algorithm Questions

## 📋 Overview

Based on research of actual tech interview experiences, algorithmic questions appear during the **live coding interview phase**, not in the initial assessment. These questions are typically medium difficulty and must be solved in real-time with screen sharing.

**Key Characteristics:**
- 15-60 minute time limit
- No IDE or debugger allowed
- Must explain thought process while coding
- Focus on practical problem-solving over complex algorithms

---

## 🎯 Common Algorithm Questions from Recent Interviews

### **1. Array Distance Problem**
**Question**: Given an array of integers, find all pairs having the smallest distance between them, and print them in lexical order.

**Example:**
```python
Input: [4, 2, 1, 3, 5]
Output: [(1,2), (2,3), (3,4), (4,5)]  # All have distance 1
```

**Solution Template:**
```python
def find_pairs_with_smallest_distance(arr):
    # Your solution here
    pass
```

### **2. Point in Triangle**  
**Question**: Given two points p, q and three points that form a triangle, determine if the points form a valid triangle, if p falls inside this triangle, and if q falls inside this triangle.

**Solution Template:**
```python
def point_in_triangle_analysis(p, q, triangle_points):
    # Return: (is_valid_triangle, p_inside, q_inside)
    pass
```

---

## 🏋️ Algorithm Practice Categories

Based on common tech interview patterns and reported questions, prioritize these algorithm types:

### **1. Array Manipulation** ⭐⭐⭐
- Two sum / pair finding
- Distance calculations  
- Array sorting and searching
- Sliding window problems

### **2. Geometry & Math** ⭐⭐⭐
- Point-in-polygon problems
- Distance calculations
- Basic geometric algorithms
- Coordinate system problems

### **3. String Processing** ⭐⭐
- Pattern matching
- String manipulation
- Substring problems
- Character frequency

### **4. Basic Data Structures** ⭐⭐
- Hash maps for lookups
- Arrays and lists
- Simple tree traversal
- Stack/queue operations

### **5. Search & Sort** ⭐⭐
- Binary search variations
- Custom sorting algorithms
- Finding elements with conditions

---

## 📝 Practice Problems for Live Coding

### **Easy Level (Build Confidence)**

#### Problem 1: Two Sum
```python
def two_sum(nums, target):
    """
    Find indices of two numbers that add up to target.
    Return first pair found.
    """
    # Time: O(n), Space: O(n)
    pass
```

#### Problem 2: Valid Parentheses  
```python
def is_valid_parentheses(s):
    """
    Determine if string has valid parentheses: ()[]{}
    """
    # Use stack approach
    pass
```

#### Problem 3: Maximum Subarray
```python
def max_subarray_sum(nums):
    """
    Find contiguous subarray with largest sum.
    """
    # Kadane's algorithm
    pass
```

### **Medium Level (Interview Difficulty)**

#### Problem 4: Merge Intervals
```python
def merge_intervals(intervals):
    """
    Merge overlapping intervals.
    Input: [[1,3],[2,6],[8,10],[15,18]]
    Output: [[1,6],[8,10],[15,18]]
    """
    pass
```

#### Problem 5: Group Anagrams
```python
def group_anagrams(strs):
    """
    Group strings that are anagrams of each other.
    """
    pass
```

#### Problem 6: Product Except Self
```python
def product_except_self(nums):
    """
    Return array where output[i] = product of all nums except nums[i]
    Cannot use division.
    """
    pass
```

### **Geometry Problems (Common in Tech Interviews)**

#### Problem 7: Point Distance
```python
def find_closest_points(points):
    """
    Find all pairs of points with minimum distance.
    """
    pass
```

#### Problem 8: Point in Triangle
```python
def point_in_triangle(point, triangle):
    """
    Determine if point lies inside triangle.
    Use barycentric coordinates or cross product method.
    """
    pass
```

#### Problem 9: Rectangle Overlap
```python
def rectangle_overlap(rect1, rect2):
    """
    Determine if two rectangles overlap.
    Rectangle: [x1, y1, x2, y2]
    """
    pass
```

---

## 🎯 Live Coding Success Strategies

### **Communication Framework:**
1. **Clarify Requirements** (2 minutes)
   - Ask about input constraints
   - Clarify expected output format
   - Discuss edge cases

2. **Plan Out Loud** (3 minutes)
   - Explain your approach
   - Discuss time/space complexity
   - Outline step-by-step solution

3. **Code with Commentary** (10-15 minutes)
   - Explain each line as you write
   - Mention why you chose specific approaches
   - Handle edge cases explicitly

4. **Test & Debug** (5 minutes)
   - Walk through with example inputs
   - Check edge cases
   - Fix any issues found

### **Common Pitfalls to Avoid:**
- Jumping straight into coding without planning
- Not handling edge cases (empty arrays, null inputs)
- Poor variable naming in live environment
- Not explaining thought process
- Getting stuck on optimization too early

### **Time Management:**
- **15-minute problems**: 3 min planning + 10 min coding + 2 min testing
- **30-minute problems**: 5 min planning + 20 min coding + 5 min testing  
- **45-minute problems**: 8 min planning + 30 min coding + 7 min testing

---

## 📅 Algorithm Practice Schedule

### **Week 1-2: Foundation**
- Day 1-3: Array problems (Two Sum, Max Subarray, etc.)
- Day 4-5: String problems (Valid Parentheses, Anagrams)
- Day 6-7: Hash map problems and practice explaining solutions

### **Week 3-4: Interview Simulation**
- Day 1-3: Medium difficulty problems under time pressure
- Day 4-5: Geometry problems (point/triangle, distance calculations)
- Day 6-7: Full mock interviews with live coding environment

### **Daily Practice Format:**
1. **Warm-up** (10 min): Review previous solution
2. **New Problem** (20-30 min): Solve under time pressure  
3. **Explanation Practice** (10 min): Explain solution out loud
4. **Optimization** (10 min): Consider alternative approaches

---

## 🚀 Ready for Live Coding Success

Remember: Tech interview live coding focuses more on **problem-solving approach** and **communication** than complex algorithmic knowledge. Practice explaining your thinking clearly and handling the pressure of real-time coding.

**Key Success Factors:**
- Clear communication throughout
- Systematic problem-solving approach  
- Proper handling of edge cases
- Clean, readable code even under pressure
- Confidence in explaining trade-offs and complexity

Good luck! 🎯