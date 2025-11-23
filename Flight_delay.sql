
mysql> use flight_database;
Database changed
mysql> SELECT Origin, Destination, AVG(DelayMinutes) AS AvgDelay
    -> FROM flight_table
    -> WHERE Cancelled = 0
    -> GROUP BY Origin, Destination
    -> ORDER BY AvgDelay DESC
    -> LIMIT 10;
+--------+-------------+----------+
| Origin | Destination | AvgDelay |
+--------+-------------+----------+
| ATL    | SEA         |  10.1373 |
| JFK    | MIA         |  10.1325 |
| ATL    | JFK         |  10.1305 |
| DFW    | JFK         |  10.1123 |
| ORD    | SEA         |  10.0808 |
| LAX    | BOS         |  10.0673 |
| ORD    | MIA         |  10.0413 |
| ATL    | BOS         |  10.0386 |
| DFW    | SEA         |  10.0309 |
| ORD    | JFK         |  10.0257 |
+--------+-------------+----------+
10 rows in set (1.36 sec)

mysql> SELECT Airline, AVG(DelayMinutes) AS AvgDelay
    -> FROM flight_table
    -> WHERE Cancelled = 0
    -> GROUP BY Airline
    -> ORDER BY AvgDelay DESC;
+-------------------+----------+
| Airline           | AvgDelay |
+-------------------+----------+
| Southwest         |  10.0697 |
| American Airlines |   9.9867 |
| United            |   9.9744 |
| Delta             |   9.9626 |
+-------------------+----------+
4 rows in set (1.21 sec)

mysql> SELECT Origin AS Airport, COUNT(*) AS TotalFlights
    -> FROM flight_table
    -> GROUP BY Origin
    -> ORDER BY TotalFlights DESC;
+---------+--------------+
| Airport | TotalFlights |
+---------+--------------+
| ORD     |       210443 |
| ATL     |       209747 |
| JFK     |       209653 |
| LAX     |       209642 |
| DFW     |       209090 |
+---------+--------------+
5 rows in set (1.42 sec)

mysql> SELECT DelayReason, COUNT(*) AS DelayCount
    -> FROM flight_table
    -> WHERE DelayReason IS NOT NULL
    -> GROUP BY DelayReason
    -> ORDER BY DelayCount DESC;
+---------------------+------------+
| DelayReason         | DelayCount |
+---------------------+------------+
| Air Traffic Control |     255892 |
| Maintenance         |     255852 |
| Weather             |     255499 |
+---------------------+------------+
3 rows in set (1.26 sec)


mysql> SELECT
    ->     YEAR(STR_TO_DATE(ScheduledDeparture, '%Y-%m-%d %H:%i:%s')) AS Year,
    ->     MONTH(STR_TO_DATE(ScheduledDeparture, '%Y-%m-%d %H:%i:%s')) AS Month,
    ->     AVG(TIMESTAMPDIFF(MINUTE,
    ->         STR_TO_DATE(ScheduledDeparture, '%Y-%m-%d %H:%i:%s'),
    ->         STR_TO_DATE(ActualDeparture, '%m-%d-%Y %H:%i'))) AS AvgDepartureDelay,
    ->     AVG(TIMESTAMPDIFF(MINUTE,
    ->         STR_TO_DATE(ScheduledArrival, '%m-%d-%Y %H:%i'),
    ->         STR_TO_DATE(ActualArrival, '%Y-%m-%d %H:%i:%s'))) AS AvgArrivalDelay
    -> FROM flight_table
    -> WHERE Cancelled = 0
    -> GROUP BY Year, Month
    -> ORDER BY Year, Month;
+------+-------+-------------------+-----------------+
| Year | Month | AvgDepartureDelay | AvgArrivalDelay |
+------+-------+-------------------+-----------------+
| 2024 |     1 |          473.8473 |        310.6450 |
+------+-------+-------------------+-----------------+
1 row in set (2.65 sec)

mysql> SELECT
    ->     Origin AS Airport,
    ->     COUNT(*) AS TotalFlights,
    ->     AVG(DelayMinutes) AS AvgDepartureDelay
    -> FROM flight_table
    -> WHERE Cancelled = 0
    -> GROUP BY Origin
    -> ORDER BY AvgDepartureDelay DESC
    -> LIMIT 5;
+---------+--------------+-------------------+
| Airport | TotalFlights | AvgDepartureDelay |
+---------+--------------+-------------------+
| ATL     |       104615 |           10.0250 |
| ORD     |       105147 |           10.0173 |
| DFW     |       104876 |           10.0158 |
| JFK     |       104617 |            9.9922 |
| LAX     |       105071 |            9.9420 |
+---------+--------------+-------------------+
5 rows in set (2.13 sec)

mysql> SELECT
    ->     Airline,
    ->     COUNT(*) AS TotalFlights,
    ->     SUM(Cancelled) AS CancelledFlights,
    ->     (SUM(Cancelled) / COUNT(*)) * 100 AS CancellationRatePercent
    -> FROM flight_table
    -> GROUP BY Airline
    -> ORDER BY CancellationRatePercent DESC;
+-------------------+--------------+------------------+-------------------------+
| Airline           | TotalFlights | CancelledFlights | CancellationRatePercent |
+-------------------+--------------+------------------+-------------------------+
| American Airlines |       262251 |           131355 |                 50.0875 |
| Delta             |       261645 |           131038 |                 50.0824 |
| United            |       261803 |           130677 |                 49.9142 |
| Southwest         |       262876 |           131179 |                 49.9015 |
+-------------------+--------------+------------------+-------------------------+
4 rows in set (3.21 sec)
