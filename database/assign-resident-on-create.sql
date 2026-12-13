CREATE OR REPLACE FUNCTION assign_resident_on_create()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
  IF NEW.resident_id IS NULL THEN
    NEW.resident_id := NEW."createdById";
  END IF;

  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS trg_assign_resident_on_create
ON maintenance_requests;

CREATE TRIGGER trg_assign_resident_on_create
BEFORE INSERT ON maintenance_requests
FOR EACH ROW
EXECUTE FUNCTION assign_resident_on_create();