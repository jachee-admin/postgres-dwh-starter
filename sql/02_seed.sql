INSERT INTO core.organizations (name) VALUES ('Acme Corp'), ('Globex');
INSERT INTO core.people (full_name, email, org_id) VALUES
  ('Jane Doe', 'jane@example.com', 1),
  ('Fred Smith', 'fred@example.com', 2);
INSERT INTO core.events (org_id, person_id, event_type, details)
VALUES (1, 1, 'signup', '{"source":"web"}'), (2, 2, 'purchase', '{"amount": 199.0}');
