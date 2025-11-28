
--Number of flights that go from NYC to Paris (Using IN)
SELECT COUNT(*) FROM routes 
WHERE 
  origin_id IN (SELECT id FROM airports AS origin WHERE origin.city = 'New York') AND
  dest_id IN (SELECT id FROM airports AS destination WHERE destination.city = 'Paris')
;

--Number of flights that go from NYC to Paris (Using inner join)
SELECT COUNT(*) AS "Count of Flights from NYC to Paris" FROM routes
JOIN airports AS origin ON routes.origin_id = origin.id 
JOIN airports AS destination ON routes.dest_id = destination.id 
WHERE 
  origin.city = 'New York' AND
  destination.city = 'Paris'
;

--Which airlines travel from NYC to Paris?
SELECT 
  origin.iata_faa AS "Origin:", 
  destination.iata_faa AS "Destination:", 
  airlines.name AS "Airline" 
FROM routes
JOIN airports AS origin ON routes.origin_id = origin.id 
JOIN airports AS destination ON routes.dest_id = destination.id 
JOIN airlines ON routes.airline_code = airlines.iata
WHERE 
  origin.city = 'New York' AND
  destination.city = 'Paris'
; 

--Find all the flights that leave NYC. Give a list of how many go to each destination city.
SELECT 
  origin.city AS "Origin:", 
  destination.city AS "Destination:", 
  COUNT(*) AS "Flights" 
FROM routes
JOIN airports AS origin ON routes.origin_id = origin.id 
JOIN airports AS destination ON routes.dest_id = destination.id 
JOIN airlines ON routes.airline_code = airlines.iata
WHERE 
  origin.city = 'New York'
GROUP BY 
  "Destination:",
  "Origin:"
;