# Service-Oriented Architecture (SOA) & XML Web Services: Master Project

A comprehensive, production-ready reference repository implementing **Service-Oriented Architecture (SOA)** and **XML Web Services**. This project covers 100% of the theoretical principles, structural validations, stylesheet transformations, and message-passing protocols defined across university course lectures, TD exercise sheets, and practical lab assignments (TPs).

---

## Table of Contents

- [Project Overview](#project-overview)
- [SOA Architectural Model](#soa-architectural-model)
- [Repository Structure](#repository-structure)
- [Technical Modules & Features](#technical-modules--features)
  - [Module 1: XML Data Modeling & Syntax Fundamentals](#module-1-xml-data-modeling--syntax-fundamentals)
  - [Module 2: DTD Validation & Grammar Rules](#module-2-dtd-validation--grammar-rules)
  - [Module 3: Advanced XSD Validation & Data Typing](#module-3-advanced-xsd-validation--data-typing)
  - [Module 4: XSLT Transformations & HTML Presentation](#module-4-xslt-transformations--html-presentation)
  - [Module 5: WSDL Abstract & Concrete Service Contracts](#module-5-wsdl-abstract--concrete-service-contracts)
  - [Module 6: SOAP Protocol Messaging & REST Alternatives](#module-6-soap-protocol-messaging--rest-alternatives)
- [Prerequisites & Setup](#prerequisites--setup)
- [Execution & Validation Guide](#execution--validation-guide)
- [Technology Stack](#technology-stack)
- [License](#license)

---

## Project Overview

Modern enterprise applications depend on distributed, platform-independent systems. This repository provides a complete, hands-on implementation of the transition from monolithic software paradigms to **Service-Oriented Architecture (SOA)** using industry-standard **XML Web Services**.

### Core Objectives
1. **Data Structuring & Validation**: Model hierarchical data domain catalogs, contact directories, and library systems using strict XML syntax, DTD grammars, and XML Schemas (XSD).
2. **Presentation & Transformation**: Render raw XML data trees into responsive HTML web pages using XSL Transformations (XSLT).
3. **Contract-Driven Web Services**: Formulate abstract WSDL descriptions defining web service operations, input/output message schemas, and physical network endpoints.
4. **Enterprise Messaging Protocols**: Construct and validate SOAP request/response envelopes featuring custom header authentication, fault diagnostics, and complex body payloads.

---

## SOA Architectural Model

This implementation adheres strictly to the fundamental triangular SOA operational model involving three main actors and six key operational lifecycle steps:

### Core SOA Roles
- **Service Provider**: Implements underlying business logic and publishes formal service contracts (WSDL).
- **Service Consumer (Client)**: Discovers services, parses interface contracts, and invokes operations over standard HTTP protocols.
- **Service Registry (UDDI)**: Serves as a centralized directory where providers publish capabilities and consumers search for available services.

### Operational Lifecycle Workflow
1. **Service Definition**: Provider creates a WSDL file outlining methods, parameters, and return formats.
2. **Service Publication**: Provider registers service metadata and WSDL contracts within a directory.
3. **Service Discovery**: Consumer queries the registry to locate required service capabilities.
4. **Registration & Binding**: Consumer binds to the service endpoint based on WSDL definitions.
5. **Invocation**: Consumer calls operations using SOAP or REST XML payloads over HTTP.
6. **Composition**: Aggregating multiple independent services into automated business workflows.

---

## Repository Structure

```
.
├── xml/
│   ├── bibliotheque.xml          # Library dataset with relational ID/IDREF attributes
│   └── annuaire.xml              # Contact directory dataset linked to XSL stylesheet
├── validation/
│   ├── dtd/
│   │   ├── annuaire.dtd           # External DTD grammar file
│   │   └── bibliotheque.dtd     # Library DTD defining relational element constraints
│   └── xsd/
│       ├── bibliotheque.xsd           # XML Schema with simple/complex types and facets
│       └── annuaire.xsd          # Contact directory schema enforcing pattern restrictions
├── xslt/
│   ├── annuaire.xsl              # XSLT stylesheet transforming contact XML to HTML
│   └── bibliotheque.xsl          # XSLT stylesheet rendering library catalog tables
├── wsdl/
│   ├── mxprotect.wsdl            # WSDL contract for MxProtect Spam Quarantine Service
│   └── articles.wsdl             # WSDL contract for Academic Research Paper Service
├── soap/
│   ├── requests/
│   │   ├── add_article_req.xml   # SOAP request envelope with header security metadata
│   │   └── queue_spam_req.xml    # SOAP payload for mail quarantine operations
│   └── responses/
│       ├── add_article_resp.xml  # Successful SOAP response payload
│       └── soap_fault.xml        # Standardized SOAP Fault error envelope
└── README.md                     # Project documentation
```

---

## Technical Modules & Features

### Module 1: XML Data Modeling & Syntax Fundamentals
- **Prolog & Tree Structure**: Valid XML documents starting with `<?xml version="1.0" encoding="UTF-8"?>` and enclosed within a single root element (`<catalog>`, `<bibliotheque>`, or `<annuaire>`).
- **Syntax Compliance**: Matching opening/closing tags, case sensitivity, attribute quote enclosure, and escaping special entities (`&lt;`, `&gt;`, `&amp;`) or utilizing `CDATA` blocks.
- **Entity Definitions**: Internal general entities (`<!ENTITY name "value">`) for text shortcuts and external parameter entities (`<!ENTITY % name SYSTEM "file.dtd">`) for modular definitions.
- **Namespaces (`xmlns`)**: Explicit handling of default and prefixed namespaces (`xmlns:art="urn:articles:schema"`) to prevent element naming collisions across schemas.

### Module 2: DTD Validation & Grammar Rules
- **Internal & External Declarations**: Inline `<!DOCTYPE root [...]>` declarations and external `.dtd` files linked via `SYSTEM` or `PUBLIC` identifiers.
- **Occurrence & Sequence Indicators**:
  - Cardinality operators: `?` (0 or 1), `+` (1 or more), `*` (0 or more).
  - Choice (`|`) vs. Sequence (`,`) ordering rules.
- **Attribute Specifications (`<!ATTLIST>`)**: Mandatory (`#REQUIRED`), optional (`#IMPLIED`), enumerated choices `(masculin|feminin)`, and relational cross-referencing via `ID`, `IDREF`, and `IDREFS`.
- **DTD Limitations Analysis**: Demonstrates DTD shortcomings regarding lack of data types (all elements are text), absence of numeric range constraints, non-XML syntax, and zero namespace awareness.

### Module 3: Advanced XSD Validation & Data Typing
- **Schema Binding**: Linking XML documents to XML Schemas using `xmlns:xsi` and `xsi:schemaLocation` / `xsi:noNamespaceSchemaLocation`.
- **Simple vs. Complex Types**:
  - Leaf elements typed with built-in primitives (`xs:string`, `xs:integer`, `xs:decimal`, `xs:date`, `xs:boolean`).
  - Containers structured with `<xs:complexType>`, `<xs:sequence>`, and `<xs:choice>`.
- **Facet Restrictions (`<xs:restriction>`)**:
  - Value bounds: `<xs:minExclusive value="0">` for prices and `<xs:minInclusive value="0">` for stock quantities.
  - Enumeration lists: `<xs:enumeration value="Hardcover"/>`.
  - Regular expressions: `<xs:pattern value="[0-9]{3}-[0-9]{10}"/>` for ISBN and contact phone validation.

### Module 4: XSLT Transformations & HTML Presentation
- **Stylesheet Binding**: Associating XML files with stylesheets via `<?xml-stylesheet type="text/xsl" href="annuaire.xsl"?>`.
- **Transformation Pipeline**: Template matching (`<xsl:template match="/">`), node iteration (`<xsl:for-each>`), conditional logic (`<xsl:if>`, `<xsl:choose>`), and sorting (`<xsl:sort>`) to dynamically generate structured HTML output.

### Module 5: WSDL Abstract & Concrete Service Contracts
- **WSDL Framework Components**:
  - `<wsdl:types>`: Enclosing XSD data schemas.
  - `<wsdl:message>`: Defining input/output payload structures.
  - `<wsdl:portType>`: Grouping logical operations (`AddArticle`, `GetArticle`, `MxProtectQueueSpam`).
  - `<wsdl:binding>`: Mapping operations to SOAP protocols over HTTP.
  - `<wsdl:service>`: Specifying physical service endpoint URIs.

### Module 6: SOAP Protocol Messaging & REST Alternatives
- **SOAP Envelope Architecture**:
  - Root container `<soapenv:Envelope>` with standard namespaces (`soapenv`, `xsd`, `xsi`).
- **SOAP Header (`<soapenv:Header>`)**: Enclosing system metadata such as authentication headers (`<art:AuthHeader>`) containing token credentials and role identifiers.
- **SOAP Body (`<soapenv:Body>`)**: Executing business operations and returning structured fault codes (`<soapenv:Fault>`) during handling exceptions (e.g., resource conflicts).
- **Messaging Styles & Formats**: Comparison of RPC vs. Document styles and Encoded vs. Literal implementations, alongside lightweight REST HTTP method mappings (`GET`, `POST`, `PUT`, `DELETE`).

---

## Prerequisites & Setup

### System Requirements
- Any standard web browser (Chrome, Firefox, Safari) for rendering XSLT HTML output.
- XML Validator CLI / IDE (`xmllint`, VS Code XML Tools, or Oxygen XML).
- API Client for Web Services (Postman, Insomnia, or SoapUI).

### Setup
Clone your repository:
```bash
git clone <repository-url>
cd <repository-directory>
```

---

## Execution & Validation Guide

### 1. Validate XML Against DTD
Using `xmllint` in a terminal:
```bash
xmllint --noout --valid xml/bibliotheque.xml
```

### 2. Validate XML Against XSD Schema
```bash
xmllint --noout --schema validation/xsd/catalog.xsd xml/catalog.xml
```

### 3. Transform XML to HTML via XSLT
```bash
xsltproc xslt/annuaire.xsl xml/annuaire.xml > output.html
```

### 4. Test SOAP Web Service Endpoints
Import `wsdl/articles.wsdl` into Postman or SoapUI, populate the header authentication tokens, and send the request payload located in `soap/requests/add_article_req.xml`.

---

## Technology Stack

| Component | Standard / Technology |
| :--- | :--- |
| **Markup Language** | XML 1.0 (eXtensible Markup Language) |
| **Grammar Validation** | DTD (Document Type Definition) |
| **Schema Validation** | W3C XML Schema 1.0 (XSD) |
| **Transformation** | XSLT 1.0 / 2.0 (eXtensible Stylesheet Language Transformations) |
| **Service Description** | WSDL 1.1 (Web Services Description Language) |
| **Messaging Protocol** | SOAP 1.1 / 1.2 & RESTful HTTP APIs |

---

## License

Distributed under the MIT License.
