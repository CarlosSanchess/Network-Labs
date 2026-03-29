# Apache Benchmark (ab)

**Apache Benchmark (ab)** is a command-line tool used to test the performance of Apache HTTP servers. It measures how web servers perform under a specific load.

## Key Features and Usage

### 1. Generating Load
- Apache Benchmark can generate load by specifying:
  - Number of requests (`-n`)
  - Number of concurrent connections (`-c`)

### 2. Performance Metrics
- Provides metrics such as:
  - **Requests Per Second (RPS)**
  - **Transfer rates**
  - **Response times**

### 3. Testing Specific URLs
- You can perform performance tests on specific URLs to evaluate server response.

### 4. Command-Line Usage
- A simple command-line tool used in the terminal or command prompt.

### 5. Example Usage
- Sending 1000 requests with 100 concurrent connections:

```bash
ab -n 1000 -c 100 http://example.com/