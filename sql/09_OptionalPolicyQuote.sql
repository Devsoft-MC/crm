-- Maintenance migration for the existing PostgreSQL baseline.
BEGIN;
SET LOCAL lock_timeout = '5s';
SET LOCAL statement_timeout = '60s';

LOCK TABLE public.policy, public.quote IN ACCESS EXCLUSIVE MODE;
LOCK TABLE public.vehicle IN SHARE ROW EXCLUSIVE MODE;

-- Stop if an existing quote's customer differs from the vehicle's recorded owner.
DO $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM public.policy AS policy
        JOIN public.quote AS quote ON quote.quoteid = policy.quoteid
        JOIN public.vehicle AS vehicle ON vehicle.vehicleid = quote.vehicleid
        WHERE quote.partyid <> vehicle.partyid
    ) THEN
        RAISE EXCEPTION 'Existing policy quotes have conflicting vehicle owners; review before migration.';
    END IF;
END;
$$;

ALTER TABLE public.policy
    ADD COLUMN partyid bigint,
    ADD COLUMN vehicleid bigint;

UPDATE public.policy AS policy
SET partyid = quote.partyid, vehicleid = quote.vehicleid
FROM public.quote AS quote
WHERE policy.quoteid = quote.quoteid;

ALTER TABLE public.quote
    ADD CONSTRAINT uq_quote__quoteid_partyid_vehicleid UNIQUE (quoteid, partyid, vehicleid);

ALTER TABLE public.policy
    ALTER COLUMN partyid SET NOT NULL,
    ALTER COLUMN vehicleid SET NOT NULL,
    ALTER COLUMN quoteid DROP NOT NULL,
    ADD CONSTRAINT fk_policy__party__partyid FOREIGN KEY (partyid) REFERENCES public.party (partyid),
    ADD CONSTRAINT fk_policy__vehicle__vehicleid FOREIGN KEY (vehicleid) REFERENCES public.vehicle (vehicleid),
    ADD CONSTRAINT fk_policy__quote__quoteid_partyid_vehicleid
        FOREIGN KEY (quoteid, partyid, vehicleid)
        REFERENCES public.quote (quoteid, partyid, vehicleid) MATCH SIMPLE;

CREATE INDEX ix_policy__partyid ON public.policy (partyid);
CREATE INDEX ix_policy__vehicleid ON public.policy (vehicleid);

COMMIT;
