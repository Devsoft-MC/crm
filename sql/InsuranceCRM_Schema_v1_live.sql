--
-- PostgreSQL database dump
--

\restrict bC1i8iRaHEJPtmAHkt48OAVRZ2ApDnq7RBoWmst9AR8bXjh83zOayy1yNGRYnlE

-- Dumped from database version 17.11
-- Dumped by pg_dump version 17.11

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

CREATE SCHEMA public;


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: activity; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.activity (
    activityid bigint NOT NULL,
    partyid bigint,
    renewalid bigint,
    userid bigint NOT NULL,
    activitytype character varying(30) NOT NULL,
    notes text,
    activitydate timestamp without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


--
-- Name: activity_activityid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.activity_activityid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: activity_activityid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.activity_activityid_seq OWNED BY public.activity.activityid;


--
-- Name: auditlog; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auditlog (
    auditid bigint NOT NULL,
    userid bigint,
    modulename character varying(100) NOT NULL,
    action character varying(50) NOT NULL,
    actiondate timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: auditlog_auditid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.auditlog_auditid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: auditlog_auditid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.auditlog_auditid_seq OWNED BY public.auditlog.auditid;


--
-- Name: branch; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.branch (
    branchid bigint NOT NULL,
    tenantid bigint NOT NULL,
    branchcode character varying(20) NOT NULL,
    branchname character varying(200) NOT NULL,
    city character varying(100),
    status boolean DEFAULT true
);


--
-- Name: branch_branchid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.branch_branchid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: branch_branchid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.branch_branchid_seq OWNED BY public.branch.branchid;


--
-- Name: commission; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.commission (
    commissionid bigint NOT NULL,
    policyid bigint NOT NULL,
    userid bigint NOT NULL,
    commissionrate numeric(5,2),
    commissionamount numeric(18,2),
    createddate timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: commission_commissionid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.commission_commissionid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: commission_commissionid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.commission_commissionid_seq OWNED BY public.commission.commissionid;


--
-- Name: customercategory; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.customercategory (
    customercategoryid integer NOT NULL,
    categoryname character varying(100) NOT NULL
);


--
-- Name: customercategory_customercategoryid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.customercategory_customercategoryid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: customercategory_customercategoryid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.customercategory_customercategoryid_seq OWNED BY public.customercategory.customercategoryid;


--
-- Name: document; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.document (
    documentid bigint NOT NULL,
    documenttypeid integer NOT NULL,
    ownertype character varying(50) NOT NULL,
    ownerid bigint NOT NULL,
    filename character varying(255) NOT NULL,
    uploadedby bigint,
    uploadeddate timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: document_documentid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.document_documentid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: document_documentid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.document_documentid_seq OWNED BY public.document.documentid;


--
-- Name: documenttype; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.documenttype (
    documenttypeid integer NOT NULL,
    documenttypename character varying(100) NOT NULL,
    createddate timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: documenttype_documenttypeid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.documenttype_documenttypeid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: documenttype_documenttypeid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.documenttype_documenttypeid_seq OWNED BY public.documenttype.documenttypeid;


--
-- Name: financialtransaction; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.financialtransaction (
    transactionid bigint NOT NULL,
    policyid bigint NOT NULL,
    transactiontype character varying(50),
    amount numeric(18,2) NOT NULL,
    transactiondate timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: financialtransaction_transactionid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.financialtransaction_transactionid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: financialtransaction_transactionid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.financialtransaction_transactionid_seq OWNED BY public.financialtransaction.transactionid;


--
-- Name: insurancecompany; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.insurancecompany (
    insurancecompanyid bigint NOT NULL,
    companycode character varying(20),
    companyname character varying(200) NOT NULL,
    isactive boolean DEFAULT true
);


--
-- Name: insurancecompany_insurancecompanyid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.insurancecompany_insurancecompanyid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: insurancecompany_insurancecompanyid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.insurancecompany_insurancecompanyid_seq OWNED BY public.insurancecompany.insurancecompanyid;


--
-- Name: insuranceproduct; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.insuranceproduct (
    insuranceproductid bigint NOT NULL,
    insurancecompanyid bigint NOT NULL,
    insurancetypeid integer NOT NULL,
    productcode character varying(50),
    productname character varying(200) NOT NULL,
    isactive boolean DEFAULT true
);


--
-- Name: insuranceproduct_insuranceproductid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.insuranceproduct_insuranceproductid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: insuranceproduct_insuranceproductid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.insuranceproduct_insuranceproductid_seq OWNED BY public.insuranceproduct.insuranceproductid;


--
-- Name: insurancetype; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.insurancetype (
    insurancetypeid integer NOT NULL,
    typecode character varying(20),
    typename character varying(100) NOT NULL
);


--
-- Name: insurancetype_insurancetypeid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.insurancetype_insurancetypeid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: insurancetype_insurancetypeid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.insurancetype_insurancetypeid_seq OWNED BY public.insurancetype.insurancetypeid;


--
-- Name: party; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.party (
    partyid bigint NOT NULL,
    tenantid bigint NOT NULL,
    branchid bigint NOT NULL,
    customercategoryid integer DEFAULT 1,
    partytype character varying(20) NOT NULL,
    customername character varying(250) NOT NULL,
    mobile character varying(30) NOT NULL,
    email character varying(150),
    status boolean DEFAULT true,
    createddate timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: party_partyid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.party_partyid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: party_partyid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.party_partyid_seq OWNED BY public.party.partyid;


--
-- Name: partycontact; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.partycontact (
    partycontactid bigint NOT NULL,
    partyid bigint NOT NULL,
    contactname character varying(200) NOT NULL,
    relationship character varying(50),
    mobile character varying(30) NOT NULL,
    email character varying(150),
    isprimary boolean DEFAULT false,
    isactive boolean DEFAULT true,
    createddate timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: partycontact_partycontactid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.partycontact_partycontactid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: partycontact_partycontactid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.partycontact_partycontactid_seq OWNED BY public.partycontact.partycontactid;


--
-- Name: policy; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.policy (
    policyid bigint NOT NULL,
    quoteid bigint NOT NULL,
    policyno character varying(100) NOT NULL,
    insurancecompanyid bigint NOT NULL,
    insuranceproductid bigint NOT NULL,
    premiumamount numeric(18,2),
    effectivedate date NOT NULL,
    expirydate date NOT NULL,
    status character varying(50),
    createddate timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: policy_policyid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.policy_policyid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: policy_policyid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.policy_policyid_seq OWNED BY public.policy.policyid;


--
-- Name: quote; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.quote (
    quoteid bigint NOT NULL,
    partyid bigint NOT NULL,
    vehicleid bigint NOT NULL,
    insurancecompanyid bigint NOT NULL,
    insuranceproductid bigint NOT NULL,
    quoteno character varying(50),
    quotedate date NOT NULL,
    premiumamount numeric(18,2),
    status character varying(50),
    createddate timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: quote_quoteid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.quote_quoteid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: quote_quoteid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.quote_quoteid_seq OWNED BY public.quote.quoteid;


--
-- Name: renewalopportunity; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.renewalopportunity (
    renewalid bigint NOT NULL,
    policyid bigint NOT NULL,
    assigneduserid bigint,
    renewalstage character varying(50),
    expectedpremium numeric(18,2),
    lostreason character varying(250),
    nextfollowupdate date,
    remarks text,
    createddate timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: renewalopportunity_renewalid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.renewalopportunity_renewalid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: renewalopportunity_renewalid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.renewalopportunity_renewalid_seq OWNED BY public.renewalopportunity.renewalid;


--
-- Name: role; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.role (
    roleid integer NOT NULL,
    rolename character varying(100) NOT NULL,
    description character varying(500)
);


--
-- Name: role_roleid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.role_roleid_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: role_roleid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.role_roleid_seq OWNED BY public.role.roleid;


--
-- Name: rolepermission; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.rolepermission (
    rolepermissionid bigint NOT NULL,
    roleid integer NOT NULL,
    modulename character varying(100) NOT NULL,
    canview boolean DEFAULT false,
    cancreate boolean DEFAULT false,
    canedit boolean DEFAULT false,
    candelete boolean DEFAULT false,
    canapprove boolean DEFAULT false
);


--
-- Name: rolepermission_rolepermissionid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.rolepermission_rolepermissionid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: rolepermission_rolepermissionid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.rolepermission_rolepermissionid_seq OWNED BY public.rolepermission.rolepermissionid;


--
-- Name: tenant; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tenant (
    tenantid bigint NOT NULL,
    tenantcode character varying(20) NOT NULL,
    tenantname character varying(200) NOT NULL,
    email character varying(150),
    phone character varying(30),
    isactive boolean DEFAULT true,
    createddate timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: tenant_tenantid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.tenant_tenantid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: tenant_tenantid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.tenant_tenantid_seq OWNED BY public.tenant.tenantid;


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    userid bigint NOT NULL,
    tenantid bigint NOT NULL,
    branchid bigint NOT NULL,
    roleid integer NOT NULL,
    employeeno character varying(30),
    firstname character varying(100) NOT NULL,
    lastname character varying(100),
    email character varying(150),
    mobile character varying(30),
    passwordhash text NOT NULL,
    isactive boolean DEFAULT true,
    createddate timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: users_userid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_userid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_userid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_userid_seq OWNED BY public.users.userid;


--
-- Name: vehicle; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.vehicle (
    vehicleid bigint NOT NULL,
    partyid bigint NOT NULL,
    plateno character varying(30) NOT NULL,
    make character varying(100),
    model character varying(100),
    manufactureyear integer,
    status boolean DEFAULT true,
    createddate timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: vehicle_vehicleid_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.vehicle_vehicleid_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: vehicle_vehicleid_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.vehicle_vehicleid_seq OWNED BY public.vehicle.vehicleid;


--
-- Name: activity activityid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.activity ALTER COLUMN activityid SET DEFAULT nextval('public.activity_activityid_seq'::regclass);


--
-- Name: auditlog auditid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auditlog ALTER COLUMN auditid SET DEFAULT nextval('public.auditlog_auditid_seq'::regclass);


--
-- Name: branch branchid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.branch ALTER COLUMN branchid SET DEFAULT nextval('public.branch_branchid_seq'::regclass);


--
-- Name: commission commissionid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.commission ALTER COLUMN commissionid SET DEFAULT nextval('public.commission_commissionid_seq'::regclass);


--
-- Name: customercategory customercategoryid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customercategory ALTER COLUMN customercategoryid SET DEFAULT nextval('public.customercategory_customercategoryid_seq'::regclass);


--
-- Name: document documentid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document ALTER COLUMN documentid SET DEFAULT nextval('public.document_documentid_seq'::regclass);


--
-- Name: documenttype documenttypeid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documenttype ALTER COLUMN documenttypeid SET DEFAULT nextval('public.documenttype_documenttypeid_seq'::regclass);


--
-- Name: financialtransaction transactionid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.financialtransaction ALTER COLUMN transactionid SET DEFAULT nextval('public.financialtransaction_transactionid_seq'::regclass);


--
-- Name: insurancecompany insurancecompanyid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insurancecompany ALTER COLUMN insurancecompanyid SET DEFAULT nextval('public.insurancecompany_insurancecompanyid_seq'::regclass);


--
-- Name: insuranceproduct insuranceproductid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insuranceproduct ALTER COLUMN insuranceproductid SET DEFAULT nextval('public.insuranceproduct_insuranceproductid_seq'::regclass);


--
-- Name: insurancetype insurancetypeid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insurancetype ALTER COLUMN insurancetypeid SET DEFAULT nextval('public.insurancetype_insurancetypeid_seq'::regclass);


--
-- Name: party partyid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.party ALTER COLUMN partyid SET DEFAULT nextval('public.party_partyid_seq'::regclass);


--
-- Name: partycontact partycontactid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.partycontact ALTER COLUMN partycontactid SET DEFAULT nextval('public.partycontact_partycontactid_seq'::regclass);


--
-- Name: policy policyid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.policy ALTER COLUMN policyid SET DEFAULT nextval('public.policy_policyid_seq'::regclass);


--
-- Name: quote quoteid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quote ALTER COLUMN quoteid SET DEFAULT nextval('public.quote_quoteid_seq'::regclass);


--
-- Name: renewalopportunity renewalid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.renewalopportunity ALTER COLUMN renewalid SET DEFAULT nextval('public.renewalopportunity_renewalid_seq'::regclass);


--
-- Name: role roleid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role ALTER COLUMN roleid SET DEFAULT nextval('public.role_roleid_seq'::regclass);


--
-- Name: rolepermission rolepermissionid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rolepermission ALTER COLUMN rolepermissionid SET DEFAULT nextval('public.rolepermission_rolepermissionid_seq'::regclass);


--
-- Name: tenant tenantid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tenant ALTER COLUMN tenantid SET DEFAULT nextval('public.tenant_tenantid_seq'::regclass);


--
-- Name: users userid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN userid SET DEFAULT nextval('public.users_userid_seq'::regclass);


--
-- Name: vehicle vehicleid; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehicle ALTER COLUMN vehicleid SET DEFAULT nextval('public.vehicle_vehicleid_seq'::regclass);


--
-- Name: activity activity_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.activity
    ADD CONSTRAINT activity_pkey PRIMARY KEY (activityid);


--
-- Name: auditlog auditlog_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auditlog
    ADD CONSTRAINT auditlog_pkey PRIMARY KEY (auditid);


--
-- Name: branch branch_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.branch
    ADD CONSTRAINT branch_pkey PRIMARY KEY (branchid);


--
-- Name: commission commission_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.commission
    ADD CONSTRAINT commission_pkey PRIMARY KEY (commissionid);


--
-- Name: customercategory customercategory_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.customercategory
    ADD CONSTRAINT customercategory_pkey PRIMARY KEY (customercategoryid);


--
-- Name: document document_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document
    ADD CONSTRAINT document_pkey PRIMARY KEY (documentid);


--
-- Name: documenttype documenttype_documenttypename_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documenttype
    ADD CONSTRAINT documenttype_documenttypename_key UNIQUE (documenttypename);


--
-- Name: documenttype documenttype_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.documenttype
    ADD CONSTRAINT documenttype_pkey PRIMARY KEY (documenttypeid);


--
-- Name: financialtransaction financialtransaction_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.financialtransaction
    ADD CONSTRAINT financialtransaction_pkey PRIMARY KEY (transactionid);


--
-- Name: insurancecompany insurancecompany_companycode_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insurancecompany
    ADD CONSTRAINT insurancecompany_companycode_key UNIQUE (companycode);


--
-- Name: insurancecompany insurancecompany_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insurancecompany
    ADD CONSTRAINT insurancecompany_pkey PRIMARY KEY (insurancecompanyid);


--
-- Name: insuranceproduct insuranceproduct_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insuranceproduct
    ADD CONSTRAINT insuranceproduct_pkey PRIMARY KEY (insuranceproductid);


--
-- Name: insurancetype insurancetype_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insurancetype
    ADD CONSTRAINT insurancetype_pkey PRIMARY KEY (insurancetypeid);


--
-- Name: party party_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.party
    ADD CONSTRAINT party_pkey PRIMARY KEY (partyid);


--
-- Name: partycontact partycontact_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.partycontact
    ADD CONSTRAINT partycontact_pkey PRIMARY KEY (partycontactid);


--
-- Name: policy policy_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.policy
    ADD CONSTRAINT policy_pkey PRIMARY KEY (policyid);


--
-- Name: policy policy_policyno_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.policy
    ADD CONSTRAINT policy_policyno_key UNIQUE (policyno);


--
-- Name: quote quote_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quote
    ADD CONSTRAINT quote_pkey PRIMARY KEY (quoteid);


--
-- Name: quote quote_quoteno_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quote
    ADD CONSTRAINT quote_quoteno_key UNIQUE (quoteno);


--
-- Name: renewalopportunity renewalopportunity_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.renewalopportunity
    ADD CONSTRAINT renewalopportunity_pkey PRIMARY KEY (renewalid);


--
-- Name: role role_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role
    ADD CONSTRAINT role_pkey PRIMARY KEY (roleid);


--
-- Name: role role_rolename_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.role
    ADD CONSTRAINT role_rolename_key UNIQUE (rolename);


--
-- Name: rolepermission rolepermission_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rolepermission
    ADD CONSTRAINT rolepermission_pkey PRIMARY KEY (rolepermissionid);


--
-- Name: tenant tenant_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tenant
    ADD CONSTRAINT tenant_pkey PRIMARY KEY (tenantid);


--
-- Name: tenant tenant_tenantcode_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tenant
    ADD CONSTRAINT tenant_tenantcode_key UNIQUE (tenantcode);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (userid);


--
-- Name: vehicle vehicle_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehicle
    ADD CONSTRAINT vehicle_pkey PRIMARY KEY (vehicleid);


--
-- Name: activity activity_partyid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.activity
    ADD CONSTRAINT activity_partyid_fkey FOREIGN KEY (partyid) REFERENCES public.party(partyid);


--
-- Name: activity activity_renewalid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.activity
    ADD CONSTRAINT activity_renewalid_fkey FOREIGN KEY (renewalid) REFERENCES public.renewalopportunity(renewalid);


--
-- Name: activity activity_userid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.activity
    ADD CONSTRAINT activity_userid_fkey FOREIGN KEY (userid) REFERENCES public.users(userid);


--
-- Name: auditlog auditlog_userid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auditlog
    ADD CONSTRAINT auditlog_userid_fkey FOREIGN KEY (userid) REFERENCES public.users(userid);


--
-- Name: commission commission_policyid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.commission
    ADD CONSTRAINT commission_policyid_fkey FOREIGN KEY (policyid) REFERENCES public.policy(policyid);


--
-- Name: commission commission_userid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.commission
    ADD CONSTRAINT commission_userid_fkey FOREIGN KEY (userid) REFERENCES public.users(userid);


--
-- Name: document document_documenttypeid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document
    ADD CONSTRAINT document_documenttypeid_fkey FOREIGN KEY (documenttypeid) REFERENCES public.documenttype(documenttypeid);


--
-- Name: document document_uploadedby_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document
    ADD CONSTRAINT document_uploadedby_fkey FOREIGN KEY (uploadedby) REFERENCES public.users(userid);


--
-- Name: financialtransaction financialtransaction_policyid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.financialtransaction
    ADD CONSTRAINT financialtransaction_policyid_fkey FOREIGN KEY (policyid) REFERENCES public.policy(policyid);


--
-- Name: branch fk_branch_tenant; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.branch
    ADD CONSTRAINT fk_branch_tenant FOREIGN KEY (tenantid) REFERENCES public.tenant(tenantid);


--
-- Name: party fk_party_branch; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.party
    ADD CONSTRAINT fk_party_branch FOREIGN KEY (branchid) REFERENCES public.branch(branchid);


--
-- Name: party fk_party_category; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.party
    ADD CONSTRAINT fk_party_category FOREIGN KEY (customercategoryid) REFERENCES public.customercategory(customercategoryid);


--
-- Name: party fk_party_tenant; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.party
    ADD CONSTRAINT fk_party_tenant FOREIGN KEY (tenantid) REFERENCES public.tenant(tenantid);


--
-- Name: vehicle fk_vehicle_party; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vehicle
    ADD CONSTRAINT fk_vehicle_party FOREIGN KEY (partyid) REFERENCES public.party(partyid);


--
-- Name: insuranceproduct insuranceproduct_insurancecompanyid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insuranceproduct
    ADD CONSTRAINT insuranceproduct_insurancecompanyid_fkey FOREIGN KEY (insurancecompanyid) REFERENCES public.insurancecompany(insurancecompanyid);


--
-- Name: insuranceproduct insuranceproduct_insurancetypeid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insuranceproduct
    ADD CONSTRAINT insuranceproduct_insurancetypeid_fkey FOREIGN KEY (insurancetypeid) REFERENCES public.insurancetype(insurancetypeid);


--
-- Name: partycontact partycontact_partyid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.partycontact
    ADD CONSTRAINT partycontact_partyid_fkey FOREIGN KEY (partyid) REFERENCES public.party(partyid);


--
-- Name: policy policy_insurancecompanyid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.policy
    ADD CONSTRAINT policy_insurancecompanyid_fkey FOREIGN KEY (insurancecompanyid) REFERENCES public.insurancecompany(insurancecompanyid);


--
-- Name: policy policy_insuranceproductid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.policy
    ADD CONSTRAINT policy_insuranceproductid_fkey FOREIGN KEY (insuranceproductid) REFERENCES public.insuranceproduct(insuranceproductid);


--
-- Name: policy policy_quoteid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.policy
    ADD CONSTRAINT policy_quoteid_fkey FOREIGN KEY (quoteid) REFERENCES public.quote(quoteid);


--
-- Name: quote quote_insurancecompanyid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quote
    ADD CONSTRAINT quote_insurancecompanyid_fkey FOREIGN KEY (insurancecompanyid) REFERENCES public.insurancecompany(insurancecompanyid);


--
-- Name: quote quote_insuranceproductid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quote
    ADD CONSTRAINT quote_insuranceproductid_fkey FOREIGN KEY (insuranceproductid) REFERENCES public.insuranceproduct(insuranceproductid);


--
-- Name: quote quote_partyid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quote
    ADD CONSTRAINT quote_partyid_fkey FOREIGN KEY (partyid) REFERENCES public.party(partyid);


--
-- Name: quote quote_vehicleid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quote
    ADD CONSTRAINT quote_vehicleid_fkey FOREIGN KEY (vehicleid) REFERENCES public.vehicle(vehicleid);


--
-- Name: renewalopportunity renewalopportunity_assigneduserid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.renewalopportunity
    ADD CONSTRAINT renewalopportunity_assigneduserid_fkey FOREIGN KEY (assigneduserid) REFERENCES public.users(userid);


--
-- Name: renewalopportunity renewalopportunity_policyid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.renewalopportunity
    ADD CONSTRAINT renewalopportunity_policyid_fkey FOREIGN KEY (policyid) REFERENCES public.policy(policyid);


--
-- Name: rolepermission rolepermission_roleid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.rolepermission
    ADD CONSTRAINT rolepermission_roleid_fkey FOREIGN KEY (roleid) REFERENCES public.role(roleid);


--
-- Name: users users_branchid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_branchid_fkey FOREIGN KEY (branchid) REFERENCES public.branch(branchid);


--
-- Name: users users_roleid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_roleid_fkey FOREIGN KEY (roleid) REFERENCES public.role(roleid);


--
-- Name: users users_tenantid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_tenantid_fkey FOREIGN KEY (tenantid) REFERENCES public.tenant(tenantid);


--
-- PostgreSQL database dump complete
--

\unrestrict bC1i8iRaHEJPtmAHkt48OAVRZ2ApDnq7RBoWmst9AR8bXjh83zOayy1yNGRYnlE
