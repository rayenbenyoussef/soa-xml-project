# SOA XML Project

A collection of XML examples covering document structure, DTD and XSD validation,
XSLT transformations, WSDL service descriptions, and SOAP messages.

## Repository contents

| Path | Content |
| --- | --- |
| `xml/annuaire.xml` | Directory records for contacts, including optional titles and verified or unverified email addresses |
| `xml/bibliotheque.xml` | Library catalog containing books, shelves, book references, and author references |
| `validation/dtd/annuaire.dtd` | DTD for the contact directory |
| `validation/dtd/bibliotheque.dtd` | DTD for the library catalog |
| `validation/xsd/annuaire.xsd` | Namespaced XSD for contact records, email, phone, date, and ID data |
| `validation/xsd/bibliotheque.xsd` | Namespaced XSD for books, shelves, prices, IDs, and ID references |
| `xslt/annuaire.xsl` | XSLT 1.0 stylesheet that renders contacts as an HTML table |
| `xslt/bibliotheque.xsl` | XSLT 1.0 stylesheet that renders books and shelves as HTML |
| `wsdl/bookstore.wsdl` | Document-style SOAP/WSDL 1.1 description of a bookstore service |
| `soap/request.xml` | Example SOAP request envelope for bookstore operations |
| `soap/response.xml` | Example SOAP response envelope |
| `soap/fault.xml` | Example SOAP 1.1 `OutOfStockFault` response |

## XML documents

Both XML datasets use separate namespaces and XSD schema locations:

- `http://www.example.com/annuaire`
- `http://www.example.com/bibliotheque`

The contact document demonstrates XML attributes, optional elements, email
verification, phone data, namespaces, and XML Schema `xs:ID` values. The library
document connects books to authors through `authorRef` and organizes books into
shelves through `IDREF`-based `bookRef` elements.

## Validation

The repository includes DTD and XSD definitions. They are separate validation
examples; the XML documents currently keep their `DOCTYPE` declarations
commented out and use `xsi:schemaLocation` to point to the XSD files.

With `xmllint`:

```bash
xmllint --noout --schema validation/xsd/annuaire.xsd xml/annuaire.xml
xmllint --noout --schema validation/xsd/bibliotheque.xsd xml/bibliotheque.xml
```

To validate the directory or library data explicitly against a DTD, first add
or enable the matching `DOCTYPE` declaration in the corresponding XML file, then
run:

```bash
xmllint --noout --valid xml/annuaire.xml
xmllint --noout --valid xml/bibliotheque.xml
```

DTD validation and XSD validation are alternative approaches for these examples;
the DTD files do not define the XML namespaces declared in the XML documents.

## XSLT transformations

The stylesheets produce HTML when processed by an XSLT 1.0 processor.

```bash
xsltproc xslt/annuaire.xsl xml/annuaire.xml > annuaire.html
xsltproc xslt/bibliotheque.xsl xml/bibliotheque.xml > bibliotheque.html
```

The library stylesheet looks up author names in `../xml/annuaire.xml` from the
`xslt` directory. Run the transformation from the repository root if the
processor resolves `document('annuaire.xml')` relative to the stylesheet rather
than the source document.

## WSDL and SOAP examples

`wsdl/bookstore.wsdl` describes these operations:

- `getBookById`
- `getBooksNumber`
- `placeOrder`
- `getOrderStatus`

The binding uses document-style SOAP over HTTP and includes literal authentication
headers for each operation. `placeOrder` declares an `OutOfStockFault` with a
book ID and available quantity.

The files in `soap/` are static envelope examples, not an executable server or
client. The WSDL endpoint is an example at
`http://localhost:8080/bookstore`; no application server implementation is included
in this repository.
