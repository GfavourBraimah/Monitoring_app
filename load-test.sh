#!/bin/bash

# Generate database load for testing
echo "[+] Generating database load for monitoring demonstration..."

for i in {1..50}
do
  echo "Running batch $i of queries..."
  
  # Connect to MySQL and run various queries
  docker exec -i mp_mysql mysql -uroot -prootpw monie_demo <<EOF
  -- Select queries
  SELECT * FROM users;
  SELECT * FROM transactions WHERE status = 'completed';
  SELECT COUNT(*) as total_users FROM users;
  SELECT user_id, SUM(amount) as total FROM transactions WHERE status = 'completed' GROUP BY user_id;
  
  -- Insert new transactions
  INSERT INTO transactions (user_id, amount, type, status) 
  VALUES 
  (1, RAND() * 100, 'credit', 'completed'),
  (2, RAND() * 50, 'debit', 'completed'),
  (3, RAND() * 75, 'credit', 'pending');
  
  -- Occasionally create a slow query
  SELECT SLEEP(0.1);
EOF
  
  sleep 1
done

echo "[+] Load test completed!"