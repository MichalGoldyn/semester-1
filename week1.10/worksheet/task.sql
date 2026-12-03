-- database: :memory:
-- W1
SELECT members.membership, count(trips.trip_id), round(sum(trips.cost), 2) From members JOIN trips ON members.member_id = trips.member_id GROUP BY members.membership ORDER BY count(trips.trip_id) DESC;
-- W2
SELECT m.first_name as fn, m.last_name as sn, count(t.trip_id) as n
From members m
JOIN trips t ON m.member_id = t.member_id
GROUP BY m.member_id, fn, sn
HAVING n > 10
ORDER BY n DESC, sn ASC;
-- W3
SELECT t.trip_id as tID, m.last_name as sn, stations.name as staName, t.duration_mins as dm
FROM members m
JOIN trips t ON m.member_id = t.member_id
JOIN stations ON t.start_station = stations.station_id
WHERE dm > 60
ORDER BY dm DESC;
-- W4
SELECT s.name as staName, count(t.trip_id) as tn
FROM trips t
JOIN stations s ON t.start_station = s.station_id
WHERE t.start_time LIKE "2026-11%"
GROUP BY s.station_id
HAVING tn > 5
ORDER BY tn DESC, staName ASC;
-- W5
SELECT m.last_name, round(sum(t.cost), 2) as totalCost
FROM members m
JOIN trips t ON m.member_id = t.member_id
JOIN bikes b ON t.bike_id = b.bike_id
WHERE b.bike_type = 'electric'
GROUP BY m.member_id
Having totalCost > 50
ORDER BY totalCost DESC;



