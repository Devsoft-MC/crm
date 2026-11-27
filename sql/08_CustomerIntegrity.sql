-- V1 customer integrity. Review against the target database before deployment.
BEGIN;

-- Customer mobile uniqueness spans all branches in a tenant.
-- Application writes should use a consistent mobile representation.
ALTER TABLE public.party
    ADD CONSTRAINT uq_party__tenantid_mobile UNIQUE (tenantid, mobile);

ALTER TABLE public.branch
    ADD CONSTRAINT uq_branch__tenantid_branchid UNIQUE (tenantid, branchid);

-- Require the customer's owning branch to belong to the customer's tenant.
ALTER TABLE public.party
    DROP CONSTRAINT fk_party_branch,
    ADD CONSTRAINT fk_party__branch__tenantid_branchid
        FOREIGN KEY (tenantid, branchid)
        REFERENCES public.branch (tenantid, branchid);

COMMIT;
