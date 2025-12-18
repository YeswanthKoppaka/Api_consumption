/* checksum : dea859d273228a8e84d5fec5850069e5 */
@cds.external : true
@CodeList.CurrencyCodes.Url : '../../../../default/iwbep/common/0001/$metadata'
@CodeList.CurrencyCodes.CollectionPath : 'Currencies'
@CodeList.UnitsOfMeasure.Url : '../../../../default/iwbep/common/0001/$metadata'
@CodeList.UnitsOfMeasure.CollectionPath : 'UnitsOfMeasure'
@Common.ApplyMultiUnitBehaviorForSortingAndFiltering : true
@Capabilities.FilterFunctions : [
  'eq',
  'ne',
  'gt',
  'ge',
  'lt',
  'le',
  'and',
  'or',
  'contains',
  'startswith',
  'endswith',
  'any',
  'all'
]
@Capabilities.SupportedFormats : [ 'application/json', 'application/pdf' ]
@PDF.Features.DocumentDescriptionReference : '../../../../default/iwbep/common/0001/$metadata'
@PDF.Features.DocumentDescriptionCollection : 'MyDocumentDescriptions'
@PDF.Features.ArchiveFormat : true
@PDF.Features.Border : true
@PDF.Features.CoverPage : true
@PDF.Features.FitToPage : true
@PDF.Features.FontName : true
@PDF.Features.FontSize : true
@PDF.Features.HeaderFooter : true
@PDF.Features.IANATimezoneFormat : true
@PDF.Features.Margin : true
@PDF.Features.Padding : true
@PDF.Features.ResultSizeDefault : 20000
@PDF.Features.ResultSizeMaximum : 20000
@PDF.Features.Signature : true
@PDF.Features.TextDirectionLayout : true
@PDF.Features.Treeview : true
@PDF.Features.UploadToFileShare : true
@Capabilities.KeyAsSegmentSupported : true
@Capabilities.AsynchronousRequestsSupported : true
service CUSTOMERRETURN {
  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Variant Configuration Characteristic'
  entity VarConfignCharacteristic_Type {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Object Key'
    @Common.Heading : 'Key of Referencing Object'
    @Common.QuickInfo : 'IB: Key of a Referencing Object'
    key VarConfigurationBusObjectKey : String(50) not null;
    @Core.Computed : true
    @Common.Label : 'SAP Obj Node Type'
    @Common.Heading : 'SAP Object Node Type'
    @Common.QuickInfo : 'SAP Object Node Type'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SBO_NODE_TYPE'
    key VarConfigurationBusObjectType : String(30) not null;
    @Core.Computed : true
    @Common.Label : 'Instance ID'
    key VarConfignInstceInternalID : Integer not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Characteristic Name'
    @Common.Heading : 'Char. Name'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ATNAM'
    key Characteristic : String(30) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Format'
    @Common.QuickInfo : 'Data type of characteristic'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ATFOR'
    CharcDataType : String(4) not null;
    @Core.Computed : true
    @Common.Label : 'Template'
    @Common.QuickInfo : 'Value with template'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ATSCH'
    CharcTemplate : String(70) not null;
    @Common.IsCurrency : true
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Currency'
    @Common.Heading : 'Crcy'
    @Common.QuickInfo : 'Currency Key'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WAERS_CURC'
    Currency : String(3);
    @Common.IsUnit : true
    @Core.Computed : true
    @Common.Label : 'Internal UoM'
    @Common.Heading : 'MU'
    @Common.QuickInfo : 'Unit of Measurement'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSEHI'
    CharcValueUnit : String(3);
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'ISO Code'
    @Common.Heading : 'ISO'
    @Common.QuickInfo : 'ISO Code for Unit of Measurement'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ISOCD_UNIT'
    VarCnfCharcISOUnit : String(3);
    @Core.Computed : true
    @Common.Label : 'Is Read-Only'
    @Common.QuickInfo : 'Is read-only'
    IsReadOnly : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Entry Required'
    EntryIsRequired : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Charc. Not To Be Displayed'
    @Common.QuickInfo : 'Characteristic Not To Be Displayed'
    CharcIsHidden : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Additional Values'
    @Common.QuickInfo : 'Indicator: Additional Values'
    AdditionalValueIsAllowed : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Multiple Values Allowed'
    @Common.QuickInfo : 'Multiple Values Are Allowed'
    MultipleValuesAreAllowed : Boolean not null;
    @Common.Composition : true
    _AssignedValue : Composition of many VarConfignAssignedValue_Type {  };
    _Instance : Association to one VariantConfigurationInstance_Type {  };
    _VariantConfiguration : Association to one VariantConfiguration_Type {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Variant Configuration Instance'
  entity VariantConfigurationInstance_Type {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Object Key'
    @Common.Heading : 'Key of Referencing Object'
    @Common.QuickInfo : 'IB: Key of a Referencing Object'
    key VarConfigurationBusObjectKey : String(50) not null;
    @Core.Computed : true
    @Common.Label : 'SAP Obj Node Type'
    @Common.Heading : 'SAP Object Node Type'
    @Common.QuickInfo : 'SAP Object Node Type'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SBO_NODE_TYPE'
    key VarConfigurationBusObjectType : String(30) not null;
    @Core.Computed : true
    @Common.Label : 'Instance ID'
    key VarConfignInstceInternalID : Integer not null;
    @Common.Label : 'Instance ID'
    VarConfignParInstceInternalID : Integer not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Material'
    @Common.QuickInfo : 'Material Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MATNR'
    Product : String(40);
    @Common.IsUpperCase : true
    @Common.Label : 'Item identification'
    @Common.Heading : 'Item ID'
    @Common.QuickInfo : 'External identification of an item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=CS_ITMID'
    IdentifierBOMItem : String(8);
    @Common.IsUpperCase : true
    @Common.Label : 'Bill Of Material Item Number'
    BillOfMaterialItemNumber : String(4);
    @Core.Computed : true
    @Measures.Unit : VarConfignQuantityUnit
    @Measures.UNECEUnit : VarConfignQuantityISOUnit
    @Common.Label : 'Amount'
    @Common.QuickInfo : 'Amount of Instance Quantity'
    VariantConfigurationQuantity : Decimal(13, 3);
    @Common.IsUnit : true
    @Core.Computed : true
    @Common.Label : 'Internal Unit'
    @Common.QuickInfo : 'Internal Unit of Measurement w/o Conversion'
    VarConfignQuantityUnit : String(3);
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'ISO Code'
    @Common.Heading : 'ISO'
    @Common.QuickInfo : 'ISO Code for Unit of Measurement'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ISOCD_UNIT'
    VarConfignQuantityISOUnit : String(3);
    @Common.Composition : true
    _Characteristic : Composition of many VarConfignCharacteristic_Type {  };
    _VariantConfiguration : Association to one VariantConfiguration_Type {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Variant Configuration'
  entity VariantConfiguration_Type {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Object Key'
    @Common.Heading : 'Key of Referencing Object'
    @Common.QuickInfo : 'IB: Key of a Referencing Object'
    key VarConfigurationBusObjectKey : String(50) not null;
    @Core.Computed : true
    @Common.Label : 'SAP Obj Node Type'
    @Common.Heading : 'SAP Object Node Type'
    @Common.QuickInfo : 'SAP Object Node Type'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SBO_NODE_TYPE'
    key VarConfigurationBusObjectType : String(30) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Configuration Status'
    @Common.Heading : 'Possible Configuration Status for SOA to be set'
    @Common.QuickInfo : 'Variant Configuration status'
    VarConfignStatus : String(1) not null;
    @Common.Composition : true
    _Instance : Composition of many VariantConfigurationInstance_Type {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Variant Configuration Assigned Value'
  entity VarConfignAssignedValue_Type {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Object Key'
    @Common.Heading : 'Key of Referencing Object'
    @Common.QuickInfo : 'IB: Key of a Referencing Object'
    key VarConfigurationBusObjectKey : String(50) not null;
    @Core.Computed : true
    @Common.Label : 'SAP Obj Node Type'
    @Common.Heading : 'SAP Object Node Type'
    @Common.QuickInfo : 'SAP Object Node Type'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SBO_NODE_TYPE'
    key VarConfigurationBusObjectType : String(30) not null;
    @Core.Computed : true
    @Common.Label : 'Instance ID'
    key VarConfignInstceInternalID : Integer not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Characteristic Name'
    @Common.Heading : 'Char. Name'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ATNAM'
    key Characteristic : String(30) not null;
    @Core.Computed : true
    @Common.Label : 'Value ID'
    @Common.QuickInfo : 'Value ID for a characteristic value'
    key VariantConfigurationValueID : String(150) not null;
    @Common.Label : 'Characteristic Value'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ATWRT'
    VarCnfCharacteristicValue : String(70);
    @Core.Computed : true
    @Common.Label : 'Value description'
    @Common.Heading : 'Description'
    @Common.QuickInfo : 'Characteristic value description'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ATWTB'
    VarCnfCharcValueDescription : String(70);
    @Measures.Unit : VarCnfCharcFromQuantityUnit
    @Measures.UNECEUnit : VarCnfCharcFromQuantityISOUnit
    @Common.Label : 'Decfloat Value (Min)'
    @Common.Heading : 'Decimal Floating Point Value (Minimum)'
    @Common.QuickInfo : 'Decimal Floating Point Value (Minimum)'
    VarCnfCharcFromQuantity : Decimal(precision: 34);
    @Common.IsUnit : true
    @Core.Computed : true
    @Common.Label : 'Internal UoM'
    @Common.Heading : 'MU'
    @Common.QuickInfo : 'Unit of Measurement'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSEHI'
    VarCnfCharcFromQuantityUnit : String(3);
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'ISO Code'
    @Common.Heading : 'ISO'
    @Common.QuickInfo : 'ISO Code for Unit of Measurement'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ISOCD_UNIT'
    VarCnfCharcFromQuantityISOUnit : String(3);
    @Core.Computed : true
    @Measures.Unit : VarCnfCharcToQuantityUnit
    @Measures.UNECEUnit : VarCnfCharcToQuantityISOUnit
    @Common.Label : 'Decfloat Value (Min)'
    @Common.Heading : 'Decimal Floating Point Value (Minimum)'
    @Common.QuickInfo : 'Decimal Floating Point Value (Minimum)'
    VarCnfCharcToQuantity : Decimal(precision: 34);
    @Common.IsUnit : true
    @Core.Computed : true
    @Common.Label : 'Internal UoM'
    @Common.Heading : 'MU'
    @Common.QuickInfo : 'Unit of Measurement'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSEHI'
    VarCnfCharcToQuantityUnit : String(3);
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'ISO Code'
    @Common.Heading : 'ISO'
    @Common.QuickInfo : 'ISO Code for Unit of Measurement'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ISOCD_UNIT'
    VarCnfCharcToQuantityISOUnit : String(3);
    @Common.Label : 'Decfloat Value (Min)'
    @Common.Heading : 'Decimal Floating Point Value (Minimum)'
    @Common.QuickInfo : 'Decimal Floating Point Value (Minimum)'
    VarCnfCharcFromNumericValue : Decimal(precision: 34);
    @Core.Computed : true
    @Common.Label : 'Decfloat Value (Max)'
    @Common.Heading : 'Decimal Floating Point Value (Maximum)'
    @Common.QuickInfo : 'Decimal Floating Point Value (Maximum)'
    VarCnfCharcToNumericValue : Decimal(precision: 34);
    @Common.Label : 'LowrBndry Date'
    @Common.Heading : 'L/B Date'
    @Common.QuickInfo : 'Lower Boundary for Date-Interval'
    VarCnfCharcFromDate : Date;
    @Common.Label : 'LowrBndry Time'
    @Common.Heading : 'L/B Time'
    @Common.QuickInfo : 'Lower Boundary for Time-Interval'
    VarCnfCharcFromTime : Time;
    @Common.Label : 'Decfloat Value (Min)'
    @Common.Heading : 'Decimal Floating Point Value (Minimum)'
    @Common.QuickInfo : 'Decimal Floating Point Value (Minimum)'
    VarCnfCharcFromAmount : Decimal(precision: 34);
    @Core.Computed : true
    @Common.Label : 'Decfloat Value (Min)'
    @Common.Heading : 'Decimal Floating Point Value (Minimum)'
    @Common.QuickInfo : 'Decimal Floating Point Value (Minimum)'
    VarCnfCharcToAmount : Decimal(precision: 34);
    @Common.IsCurrency : true
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Currency'
    @Common.Heading : 'Crcy'
    @Common.QuickInfo : 'Currency Key'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WAERS_CURC'
    VarCnfCharcCurrency : String(3);
    @Core.Computed : true
    @Common.Label : 'Assignment Type'
    @Common.QuickInfo : 'Characteristic Value Assignment Type'
    VarConfignValueAssignmentType : Integer not null;
    _Characteristic : Association to one VarConfignCharacteristic_Type {  };
    _VariantConfiguration : Association to one VariantConfiguration_Type {  };
  };

  @cds.external : true
  type SAP__Message {
    code : String not null;
    message : String not null;
    target : String;
    additionalTargets : many String not null;
    transition : Boolean not null;
    @odata.Type : 'Edm.Byte'
    numericSeverity : Integer not null;
    longtextUrl : String;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Returns Order Header'
  @Common.Messages : SAP__Messages
  @Capabilities.NavigationRestrictions.RestrictedProperties : [
    { NavigationProperty: _Item, InsertRestrictions: { Insertable: true } },
    {
      NavigationProperty: _Partner,
      InsertRestrictions: { Insertable: true }
    },
    {
      NavigationProperty: _PricingElement,
      InsertRestrictions: { Insertable: true },
      FilterRestrictions: { Filterable: false }
    },
    { NavigationProperty: _Text, InsertRestrictions: { Insertable: true } }
  ]
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.InsertRestrictions.RequiredProperties : [ 'CustomerReturnType' ]
  @Capabilities.UpdateRestrictions.DeltaUpdateSupported : true
  @Capabilities.UpdateRestrictions.NonUpdatableProperties : [ 'CustomerReturn', 'CustomerReturnType', 'ReferenceSDDocument' ]
  @Capabilities.UpdateRestrictions.NonUpdatableNavigationProperties : [ '_Item', '_Partner', '_PricingElement', '_Text' ]
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  @Capabilities.DeepUpdateSupport.ContentIDSupported : true
  @Capabilities.DeleteRestrictions.Deletable : false
  @Core.OptimisticConcurrency : [ 'LastChangeDateTime' ]
  @Capabilities.FilterRestrictions.FilterExpressionRestrictions : [
    { Property: CustomerReturnType, AllowedExpressions: 'MultiValue' },
    { Property: TotalNetAmount, AllowedExpressions: 'MultiValue' }
  ]
  entity CustomerReturn {
    @Core.Immutable : true
    @Common.IsUpperCase : true
    @Common.Label : 'Customer Return'
    @Common.Heading : 'Return'
    key CustomerReturn : String(10) not null;
    @Common.SAPObjectNodeTypeReference : 'CustomerReturnType'
    @Core.Immutable : true
    @Common.IsUpperCase : true
    @Common.Label : 'Customer Return Type'
    CustomerReturnType : String(4) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Sales Organization'
    @Common.Heading : 'SOrg.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VKORG'
    SalesOrganization : String(4) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Division'
    @Common.Heading : 'Dv'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SPART'
    OrganizationDivision : String(2) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Distribution Channel'
    @Common.Heading : 'DChl'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VTWEG'
    DistributionChannel : String(2) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Sales District'
    @Common.Heading : 'SDst'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=BZIRK'
    SalesDistrict : String(6) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Sales Group'
    @Common.Heading : 'SGrp'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VKGRP'
    SalesGroup : String(3) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Sales Office'
    @Common.Heading : 'SOff.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VKBUR'
    SalesOffice : String(4) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Sold-to Party'
    @Common.Heading : 'Sold-to'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KUNAG'
    SoldToParty : String(10) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Created By'
    @Common.QuickInfo : 'Name of Person Responsible for Creating the Object'
    CreatedByUser : String(12) not null;
    @Core.Computed : true
    @Common.Label : 'Created On'
    @Common.QuickInfo : 'Record Creation Date'
    CreationDate : Date;
    @odata.Precision : 7
    @odata.Type : 'Edm.DateTimeOffset'
    @Core.Computed : true
    @Common.Label : 'Time Stamp'
    @Common.QuickInfo : 'UTC Time Stamp in Long Form (YYYYMMDDhhmmssmmmuuun)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=TIMESTAMPL'
    LastChangeDateTime : Timestamp;
    @Common.Label : 'Customer Reference'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=BSTKD'
    PurchaseOrderByCustomer : String(35) not null;
    @Common.Label : 'Customer Reference Date'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VDM_SD_CUSTOMER_REFERENCE_DATE'
    CustomerPurchaseOrderDate : Date;
    @Common.Label : 'Customer Reference (Ship-to Party)'
    @Common.QuickInfo : 'Ship-to Party''s Customer Reference'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SD_PURCHASE_ORDER_BY_SHIPTO'
    PurchaseOrderByShipToParty : String(35) not null;
    @Common.Label : 'Your Reference'
    @Common.Heading : 'Your Ref.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=IHREZ'
    CorrespncExternalReference : String(12) not null;
    @Common.Label : 'Your Reference'
    @Common.Heading : 'Ship-to Char'
    @Common.QuickInfo : 'Ship-to Party Character'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=IHREZ_E'
    CorrespncExtRefByShipToParty : String(12) not null;
    @Common.SAPObjectNodeTypeReference : 'PurchaseOrderTypeByCustomer'
    @Common.IsUpperCase : true
    @Common.Label : 'Purchase Order Type'
    @Common.Heading : 'POtyp'
    @Common.QuickInfo : 'Customer Purchase Order Type'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=BSARK'
    CustomerPurchaseOrderType : String(4) not null;
    @Common.Label : 'Document Date'
    @Common.Heading : 'Doc. Date'
    @Common.QuickInfo : 'Document Date (Date Received/Sent)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=AUDAT'
    CustomerReturnDate : Date;
    @Common.SAPObjectNodeTypeReference : 'Currency'
    @Common.IsCurrency : true
    @Common.IsUpperCase : true
    @Common.Label : 'Document Currency'
    @Common.Heading : 'Crcy'
    @Common.QuickInfo : 'SD Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WAERK'
    TransactionCurrency : String(3) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Net Value'
    @Common.QuickInfo : 'Net Value of the Sales Document in Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=NETWR_AK'
    TotalNetAmount : Decimal(precision: 15) not null;
    @Core.Immutable : true
    @Common.IsUpperCase : true
    @Common.Label : 'Reference Document'
    @Common.Heading : 'Ref. Doc.'
    @Common.QuickInfo : 'Document Number of Reference Document'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VGBEL'
    ReferenceSDDocument : String(10);
    @Core.Computed : true
    @Common.Label : 'Reference Document Category'
    ReferenceSDDocumentCategory : String(4);
    @Common.SAPObjectNodeTypeReference : 'SalesDocumentReason'
    @Common.IsUpperCase : true
    @Common.Label : 'Returns Order Reason'
    SDDocumentReason : String(3) not null;
    @Common.Label : 'Pricing Date'
    @Common.Heading : 'Pricing Dt'
    @Common.QuickInfo : 'Date for Pricing and Exchange Rate'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRSDT'
    PricingDate : Date;
    @Common.Label : 'Requested Delivery Date'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=REQD_DELIVERY_DATE'
    RequestedDeliveryDate : Date;
    @Common.IsUpperCase : true
    @Common.Label : 'Shipping Type'
    @Common.Heading : 'ST'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VSARTTR'
    ShippingType : String(2) not null;
    @Common.SAPObjectNodeTypeReference : 'BillingBlockReason'
    @Common.IsUpperCase : true
    @Common.Label : 'Billing Block'
    @Common.Heading : 'BB'
    @Common.QuickInfo : 'Billing Block in SD Document'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=FAKSK'
    HeaderBillingBlockReason : String(2) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Delivery Block'
    @Common.Heading : 'DlBl'
    @Common.QuickInfo : 'Delivery Block (Document Header)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LIFSK'
    DeliveryBlockReason : String(2) not null;
    @Common.SAPObjectNodeTypeReference : 'IncotermsClassification'
    @Common.IsUpperCase : true
    @Common.Label : 'Incoterms'
    @Common.Heading : 'IncoT'
    @Common.QuickInfo : 'Incoterms (Part 1)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=INCO1'
    IncotermsClassification : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'IncotermsVersion'
    @Common.IsUpperCase : true
    @Common.Label : 'Incoterms Version'
    @Common.Heading : 'IncoV'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=INCOV'
    IncotermsVersion : String(4) not null;
    @Common.Label : 'Incoterms Location 1'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=INCO2_L'
    IncotermsLocation1 : String(70) not null;
    @Common.Label : 'Incoterms Location 2'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=INCO3_L'
    IncotermsLocation2 : String(70) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Terms of Payment'
    @Common.QuickInfo : 'Key for Terms of Payment'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=DZTERM'
    CustomerPaymentTerms : String(4) not null;
    @Common.SAPObjectNodeTypeReference : 'PaymentMethod'
    @Common.IsUpperCase : true
    @Common.Label : 'Payment Method'
    @Common.Heading : 'PM'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SCHZW_BSEG'
    PaymentMethod : String(1) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Reference'
    @Common.QuickInfo : 'Reference Document Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=XBLNR_V1'
    AccountingDocExternalReference : String(16) not null;
    @Common.Label : 'Assignment'
    @Common.QuickInfo : 'Assignment Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ORDNR_V'
    AssignmentReference : String(18) not null;
    @Common.SAPObjectNodeTypeReference : 'CustomerReturnApprovalReason'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Approval Request Reason'
    @Common.QuickInfo : 'Approval Request Reason ID'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SD_APM_APPROVAL_REASON_VDM'
    CustomerReturnApprovalReason : String(4) not null;
    @Common.SAPObjectNodeTypeReference : 'OverallSDDocumentRejectionSts'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Rejection Status'
    @Common.Heading : 'Rj'
    @Common.QuickInfo : 'Rejection Status (All Items)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ABSTK'
    OverallSDDocumentRejectionSts : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'OverallSDProcessStatus'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Overall Status'
    @Common.Heading : 'OS'
    @Common.QuickInfo : 'Overall Processing Status (Header/All Items)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=GBSTK'
    OverallSDProcessStatus : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'SalesDocApprovalStatus'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Approval Status'
    @Common.QuickInfo : 'Document Approval Status'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SD_APM_APPROVAL_STATUS'
    SalesDocApprovalStatus : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Refunding Status'
    @Common.QuickInfo : 'Status of Returns Refund Determination'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_FIN_STATUS'
    RetsMgmtCompnProcgStatus : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Logistical Status'
    @Common.Heading : 'LSts.'
    @Common.QuickInfo : 'Logistical Processing Status of a Return'
    RetsMgmtLogProcgStatus : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Processing Status'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_PROC_STATUS'
    RetsMgmtProcessingStatus : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Process ID No.'
    @Common.Heading : 'Process ID'
    @Common.QuickInfo : 'Process Identification Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_PROCESS_ID'
    RetsMgmtProcess : String(10) not null;
    SAP__Messages : many SAP__Message not null;
    @Common.Composition : true
    _Item : Composition of many CustomerReturnItem {  };
    @Common.Composition : true
    _Partner : Composition of many CustomerReturnPartner {  };
    @Common.Composition : true
    _PricingElement : Composition of many CustRetPricingElement {  };
    @Common.Composition : true
    _Text : Composition of many CustomerReturnText {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Returns Order Items'
  @Common.SemanticKey : [ 'CustomerReturnItem', 'CustomerReturn' ]
  @Common.Messages : SAP__Messages
  @Capabilities.NavigationRestrictions.RestrictedProperties : [
    {
      NavigationProperty: _ItemPartner,
      InsertRestrictions: { Insertable: true }
    },
    {
      NavigationProperty: _ItemPricingElement,
      InsertRestrictions: { Insertable: true },
      FilterRestrictions: { Filterable: false }
    },
    {
      NavigationProperty: _ItemText,
      InsertRestrictions: { Insertable: true }
    },
    {
      NavigationProperty: _VariantConfiguration,
      InsertRestrictions: { Insertable: true },
      SortRestrictions: { Sortable: false },
      FilterRestrictions: { Filterable: false }
    }
  ]
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.UpdateRestrictions.DeltaUpdateSupported : true
  @Capabilities.UpdateRestrictions.NonUpdatableProperties : [
    'CustomerReturnItem',
    'ReferenceSDDocument',
    'ReferenceSDDocumentItem'
  ]
  @Capabilities.UpdateRestrictions.NonUpdatableNavigationProperties : [
    '_CustomerReturn',
    '_ItemPartner',
    '_ItemPricingElement',
    '_ItemProcessStep',
    '_ItemText',
    '_VariantConfiguration'
  ]
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  @Capabilities.DeepUpdateSupport.ContentIDSupported : true
  @Capabilities.InsertRestrictions.Insertable : false
  @Core.OptimisticConcurrency : [ '_CustomerReturn/LastChangeDateTime' ]
  @Capabilities.FilterRestrictions.FilterExpressionRestrictions : [
    { Property: RequestedQuantity, AllowedExpressions: 'MultiValue' },
    { Property: RequestedQuantitySAPUnit, AllowedExpressions: 'MultiValue' },
    { Property: RequestedQuantityISOUnit, AllowedExpressions: 'MultiValue' },
    { Property: ItemGrossWeight, AllowedExpressions: 'MultiValue' },
    { Property: ItemNetWeight, AllowedExpressions: 'MultiValue' },
    { Property: ItemWeightSAPUnit, AllowedExpressions: 'MultiValue' },
    { Property: ItemWeightISOUnit, AllowedExpressions: 'MultiValue' },
    { Property: ItemVolume, AllowedExpressions: 'MultiValue' },
    { Property: ItemVolumeSAPUnit, AllowedExpressions: 'MultiValue' },
    { Property: ItemVolumeISOUnit, AllowedExpressions: 'MultiValue' },
    {
      Property: ReplacementProductQuantity,
      AllowedExpressions: 'MultiValue'
    },
    { Property: RplcmtProdQtySAPUnit, AllowedExpressions: 'MultiValue' },
    { Property: RplcmtProdQtyISOUnit, AllowedExpressions: 'MultiValue' },
    { Property: NetAmount, AllowedExpressions: 'MultiValue' },
    { Property: TaxAmount, AllowedExpressions: 'MultiValue' },
    { Property: Subtotal1Amount, AllowedExpressions: 'MultiValue' },
    { Property: Subtotal2Amount, AllowedExpressions: 'MultiValue' },
    { Property: Subtotal3Amount, AllowedExpressions: 'MultiValue' },
    { Property: Subtotal4Amount, AllowedExpressions: 'MultiValue' },
    { Property: Subtotal5Amount, AllowedExpressions: 'MultiValue' },
    { Property: Subtotal6Amount, AllowedExpressions: 'MultiValue' },
    {
      Property: ![_VariantConfiguration/_Instance/VariantConfigurationQuantity],
      AllowedExpressions: 'MultiValue'
    },
    {
      Property: ![_VariantConfiguration/_Instance/VarConfignQuantityUnit],
      AllowedExpressions: 'MultiValue'
    },
    {
      Property: ![_VariantConfiguration/_Instance/VarConfignQuantityISOUnit],
      AllowedExpressions: 'MultiValue'
    },
    {
      Property: ![_VariantConfiguration/_Instance/_Characteristic/_AssignedValue/VarCnfCharcFromQuantity],
      AllowedExpressions: 'MultiValue'
    },
    {
      Property: ![_VariantConfiguration/_Instance/_Characteristic/_AssignedValue/VarCnfCharcFromQuantityUnit],
      AllowedExpressions: 'MultiValue'
    },
    {
      Property: ![_VariantConfiguration/_Instance/_Characteristic/_AssignedValue/VarCnfCharcFromQuantityISOUnit],
      AllowedExpressions: 'MultiValue'
    },
    {
      Property: ![_VariantConfiguration/_Instance/_Characteristic/_AssignedValue/VarCnfCharcToQuantity],
      AllowedExpressions: 'MultiValue'
    },
    {
      Property: ![_VariantConfiguration/_Instance/_Characteristic/_AssignedValue/VarCnfCharcToQuantityUnit],
      AllowedExpressions: 'MultiValue'
    },
    {
      Property: ![_VariantConfiguration/_Instance/_Characteristic/_AssignedValue/VarCnfCharcToQuantityISOUnit],
      AllowedExpressions: 'MultiValue'
    }
  ]
  entity CustomerReturnItem {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Customer Return'
    @Common.Heading : 'Return'
    key CustomerReturn : String(10) not null;
    @Core.Immutable : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Customer Return Item'
    @Common.Heading : 'Return Itm'
    key CustomerReturnItem : String(6) not null;
    @Common.IsDigitSequence : true
    @Common.Label : 'Higher-Level Item'
    @Common.Heading : 'HgLvIt'
    @Common.QuickInfo : 'Higher-Level Item in Bill of Material Structures'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=UEPOS'
    HigherLevelItem : String(6);
    @Common.IsUpperCase : true
    @Common.Label : 'Item Category'
    @Common.Heading : 'ItCa'
    @Common.QuickInfo : 'Sales Document Item Category'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PSTYV'
    CustomerReturnItemCategory : String(4) not null;
    @Common.Label : 'Item Description'
    @Common.QuickInfo : 'Short Text for Sales Order Item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ARKTX'
    CustomerReturnItemText : String(40) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Product'
    @Common.QuickInfo : 'Product Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRODUCTNUMBER'
    Product : String(40) not null;
    @Common.SAPObjectNodeTypeReference : 'ProductGroup'
    @Common.IsUpperCase : true
    @Common.Label : 'Product Group'
    @Common.Heading : 'Prd Group'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRODUCTGROUP'
    ProductGroup : String(9) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Customer Material'
    @Common.Heading : 'Customer Material Number'
    @Common.QuickInfo : 'Material Number Used by Customer'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MATNR_KU'
    MaterialByCustomer : String(35) not null;
    @Common.Label : 'Customer Reference'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=BSTKD'
    PurchaseOrderByCustomer : String(35) not null;
    @Common.Label : 'Customer Reference (Ship-to Party)'
    @Common.QuickInfo : 'Ship-to Party''s Customer Reference'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SD_PURCHASE_ORDER_BY_SHIPTO'
    PurchaseOrderByShipToParty : String(35) not null;
    @Common.Label : 'Your Reference'
    @Common.Heading : 'Your Ref.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=IHREZ'
    CorrespncExternalReference : String(12) not null;
    @Common.Label : 'Your Reference'
    @Common.Heading : 'Ship-to Char'
    @Common.QuickInfo : 'Ship-to Party Character'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=IHREZ_E'
    CorrespncExtRefByShipToParty : String(12) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Purchase Order Item'
    @Common.Heading : 'POItem'
    @Common.QuickInfo : 'Item Number of the Underlying Purchase Order'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=POSEX'
    UnderlyingPurchaseOrderItem : String(6) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Purchase Order Item'
    @Common.Heading : 'POItem'
    @Common.QuickInfo : 'Item Number of the Underlying Purchase Order'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=POSEX_E'
    UndrlgPurOrdItmByShipToParty : String(6) not null;
    @Measures.Unit : RequestedQuantitySAPUnit
    @Measures.UNECEUnit : RequestedQuantityISOUnit
    @Validation.Minimum : 0
    @Common.Label : 'Requested Quantity'
    @Common.Heading : 'Reqd Qty'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=REQD_QTY'
    RequestedQuantity : Decimal(15, 3) not null;
    @Common.IsUnit : true
    @Common.Label : 'Requested Qty Unit'
    @Common.Heading : 'RQ Unit'
    @Common.QuickInfo : 'Unit of the Requested Quantity'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=REQD_QTY_UNIT'
    RequestedQuantitySAPUnit : String(3) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'ISO Code Req. Qty'
    @Common.Heading : 'ISO Unit Code for Requested Quantity'
    @Common.QuickInfo : 'ISO Unit Code for Requested Quantity'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SD_REQD_QTY_ISOUNIT'
    RequestedQuantityISOUnit : String(3) not null;
    @Core.Computed : true
    @Measures.Unit : ItemWeightSAPUnit
    @Measures.UNECEUnit : ItemWeightISOUnit
    @Common.Label : 'Gross Weight'
    @Common.QuickInfo : 'Gross Weight of the Item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=BRGEW_AP'
    ItemGrossWeight : Decimal(15, 3) not null;
    @Core.Computed : true
    @Measures.Unit : ItemWeightSAPUnit
    @Measures.UNECEUnit : ItemWeightISOUnit
    @Common.Label : 'Net Weight'
    @Common.QuickInfo : 'Net Weight of the Item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=NTGEW_AP'
    ItemNetWeight : Decimal(15, 3) not null;
    @Common.IsUnit : true
    @Core.Computed : true
    @Common.Label : 'Unit of Weight'
    @Common.Heading : 'WUn'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=GEWEI'
    ItemWeightSAPUnit : String(3) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'ISO Code Item Weight'
    @Common.Heading : 'ISO Unit Code for Item Weight'
    @Common.QuickInfo : 'ISO Unit Code for Item Weight'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SD_ITM_WGT_ISOUNIT'
    ItemWeightISOUnit : String(3) not null;
    @Core.Computed : true
    @Measures.Unit : ItemVolumeSAPUnit
    @Measures.UNECEUnit : ItemVolumeISOUnit
    @Common.Label : 'Volume'
    @Common.QuickInfo : 'Volume of the item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VOLUM_AP'
    ItemVolume : Decimal(15, 3) not null;
    @Common.IsUnit : true
    @Core.Computed : true
    @Common.Label : 'Volume Unit'
    @Common.Heading : 'VUn'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VOLEH'
    ItemVolumeSAPUnit : String(3) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'ISO Unit Item Volume'
    @Common.Heading : 'ISO Unit Code for Item Volume'
    @Common.QuickInfo : 'ISO Unit Code for Item Volume'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SD_ITM_VOL_ISOUNIT'
    ItemVolumeISOUnit : String(3) not null;
    @Common.Label : 'Pricing Date'
    @Common.Heading : 'Pricing Dt'
    @Common.QuickInfo : 'Date for Pricing and Exchange Rate'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRSDT'
    PricingDate : Date;
    @Common.IsUpperCase : true
    @Common.Label : 'Terms of Payment'
    @Common.QuickInfo : 'Key for Terms of Payment'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=DZTERM'
    CustomerPaymentTerms : String(4) not null;
    @Common.SAPObjectNodeTypeReference : 'IncotermsClassification'
    @Common.IsUpperCase : true
    @Common.Label : 'Incoterms'
    @Common.Heading : 'IncoT'
    @Common.QuickInfo : 'Incoterms (Part 1)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=INCO1'
    IncotermsClassification : String(3) not null;
    @Common.Label : 'Incoterms Location 1'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=INCO2_L'
    IncotermsLocation1 : String(70) not null;
    @Common.Label : 'Incoterms Location 2'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=INCO3_L'
    IncotermsLocation2 : String(70) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Profit Center'
    @Common.Heading : 'Profit Ctr'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PRCTR'
    ProfitCenter : String(10) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'WBS Element'
    @Common.QuickInfo : 'Work Breakdown Structure Element (WBS Element) Edited'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PS_POSID_EDIT'
    WBSElementExternalID : String(24) not null;
    @Common.SAPObjectNodeTypeReference : 'SalesDocumentRjcnReason'
    @Common.IsUpperCase : true
    @Common.Label : 'Reason for Rejection'
    @Common.Heading : 'Rj'
    @Common.QuickInfo : 'Reason for Rejection of Sales Documents'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ABGRU_VA'
    SalesDocumentRjcnReason : String(2) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Billing Block'
    @Common.Heading : 'BB'
    @Common.QuickInfo : 'Billing Block for Item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=FAKSP_AP'
    ItemBillingBlockReason : String(2) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Plant'
    @Common.Heading : 'Plnt'
    @Common.QuickInfo : 'Plant (Own or External)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WERKS_EXT'
    Plant : String(4) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Shipping Type'
    @Common.Heading : 'ST'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VSARTTR'
    ShippingType : String(2) not null;
    @Common.SAPObjectNodeTypeReference : 'StorageLocation'
    @Common.IsUpperCase : true
    @Common.Label : 'Storage Location'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LGORT_D'
    StorageLocation : String(4) not null;
    @Common.SAPObjectNodeTypeReference : 'ShippingPoint'
    @Common.IsUpperCase : true
    @Common.Label : 'Shipping Point'
    @Common.Heading : 'ShPt'
    @Common.QuickInfo : 'Shipping Point / Receiving Point'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VSTEL'
    ShippingPoint : String(4) not null;
    @Common.IsDigitSequence : true
    @Common.Label : 'Delivery Priority'
    @Common.Heading : 'DPrio'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LPRIO'
    DeliveryPriority : String(2) not null;
    @Common.Label : 'Replacem. Requested'
    @Common.Heading : 'Replacement  Requested'
    @Common.QuickInfo : 'Replacement Material from Supplier Requested'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_REPLACEMENT_REQUESTED'
    RplcmtProdFrmSuplrIsReqd : Boolean not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Supplying Plant'
    @Common.QuickInfo : 'Supplying Plant for Replacement Material'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_REPLACE_PLANT'
    RplcmtProdSupplyingPlant : String(4) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Supplier'
    @Common.QuickInfo : 'Account Number of Supplier'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LIFNR'
    Supplier : String(10) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Supplier RMA Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_VRMA_NR'
    SupplierRetMatlAuthzn : String(20) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Batch'
    @Common.QuickInfo : 'Batch Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=CHARG_D'
    Batch : String(10) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Customer RMA Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_CRMA_NR'
    CustRetMatlAuthzn : String(20) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Configuration'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=CUOBJ_VA'
    ProductConfiguration : String(18) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Replacement Product'
    ReplacementProduct : String(40) not null;
    @Measures.Unit : RplcmtProdQtySAPUnit
    @Measures.UNECEUnit : RplcmtProdQtyISOUnit
    @Common.Label : 'Replacement Quantity'
    @Common.QuickInfo : 'Replacement Material Quantity'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_REPLACE_QTY'
    ReplacementProductQuantity : Decimal(15, 3) not null;
    @Common.IsUnit : true
    @Common.Label : 'Replacement UoM'
    @Common.Heading : 'Replacement Unit of Measure'
    @Common.QuickInfo : 'Replacement Material Unit of Measure'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_REPLACE_UNIT'
    RplcmtProdQtySAPUnit : String(3) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'ISO Code Req. Qty'
    @Common.Heading : 'ISO Unit Code for Requested Quantity'
    @Common.QuickInfo : 'ISO Unit Code for Requested Quantity'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SD_REQD_QTY_ISOUNIT'
    RplcmtProdQtyISOUnit : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'ReturnReason'
    @Common.IsUpperCase : true
    @Common.Label : 'Return Reason'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_RETURNS_REASON'
    ReturnReason : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'ReturnsInspectionResult'
    @Common.IsUpperCase : true
    @Common.Label : 'Inspection Code'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_INSPECTION_CODE'
    ReturnsInspectionCode : String(4) not null;
    @Common.SAPObjectNodeTypeReference : 'ReturnsFollowUpActivity'
    @Common.IsUpperCase : true
    @Common.Label : 'Follow-Up Activity'
    @Common.Heading : 'Act.'
    @Common.QuickInfo : 'Follow-Up Activity Code'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_FU_CODE'
    CustRetItmFollowUpActivity : String(4) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Next Follow-Up Act.'
    @Common.Heading : 'Next Follow-Up Activity'
    @Common.QuickInfo : 'Default for Next Follow-Up Activity in Material Inspection'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_NFU_CODE'
    NextFllwUpActivityForMatlInsp : String(4) not null;
    @Common.Label : 'Prelim. Refund Det.'
    @Common.Heading : 'Preliminary Refund'
    @Common.QuickInfo : 'Preliminary Refund Determined'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_PRELIMINARY_REFUND'
    PrelimRefundIsDetermined : Boolean not null;
    ReturnsProductHasBeenReceived : Boolean not null;
    @Common.SAPObjectNodeTypeReference : 'ReturnsRefundExtent'
    @Common.IsUpperCase : true
    @Common.Label : 'Refund Code'
    @Common.QuickInfo : 'Returns Refund Code'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_RETURNS_REFUND_CODE'
    ReturnsRefundCode : String(3) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Refund Control'
    @Common.Heading : 'Refund Ctrl'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_REFUND_CONTROL'
    ReturnsRefundProcgMode : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'SalesDocumentRjcnReason'
    @Common.IsUpperCase : true
    @Common.Label : 'CMR Rejection Reason'
    @Common.QuickInfo : 'Rejection Reason for Credit Memo Request'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_CMR_ABGRU'
    ReturnsRefundRjcnReason : String(2) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Refund Type'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_REFUND_TYPE'
    ReturnsRefundType : String(1) not null;
    @Common.Label : 'Suspend Valuation'
    @Common.Heading : 'Suspend Product Valuation Initiated by Refund'
    @Common.QuickInfo : 'Suspend Product Valuation Initiated by Refund'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_SUSPEND_VALUATION'
    RetsProdValnIsSuspended : Boolean not null;
    @Common.Label : 'Automatic Inspection'
    @Common.Heading : 'Automatic Inspection After Goods Receipt'
    @Common.QuickInfo : 'Automatic Inspection After Goods Receipt'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_AUTOMATIC_INSPECTION'
    RetsInspIsCrtedAutomly : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Supplier RMA Requird'
    @Common.Heading : 'Supplier RMA Number Required'
    @Common.QuickInfo : 'Supplier RMA Number Required'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_VRMA_REQ'
    SuplrRetMatlAuthznIsRequired : Boolean not null;
    @Common.Label : 'Inspect. at Customer'
    @Common.Heading : 'Inspect. at Customer Site'
    @Common.QuickInfo : 'Inspection at Customer Site'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_AT_CUSTOMER_SITE'
    ProductIsInspectedAtCustSite : Boolean not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Approval'
    @Common.QuickInfo : 'Approval Block'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_APPROVAL_BLOCK'
    RetsMgmtProcessingBlock : String(1) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Net Value'
    @Common.QuickInfo : 'Net Value of the Document Item in Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=NETWR_AP'
    NetAmount : Decimal(precision: 15) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Tax Amount'
    @Common.QuickInfo : 'Tax Amount in Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MWSBP'
    TaxAmount : Decimal(precision: 13) not null;
    @Common.SAPObjectNodeTypeReference : 'Currency'
    @Common.IsCurrency : true
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Document Currency'
    @Common.Heading : 'Crcy'
    @Common.QuickInfo : 'SD Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WAERK'
    TransactionCurrency : String(3) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Subtotal 1'
    @Common.QuickInfo : 'Subtotal 1 from Pricing Procedure for Price Element'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KZWI1'
    Subtotal1Amount : Decimal(precision: 13) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Subtotal 2'
    @Common.QuickInfo : 'Subtotal 2 from Pricing Procedure for Price Element'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KZWI2'
    Subtotal2Amount : Decimal(precision: 13) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Subtotal 3'
    @Common.QuickInfo : 'Subtotal 3 from Pricing Procedure for Price Element'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KZWI3'
    Subtotal3Amount : Decimal(precision: 13) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Subtotal 4'
    @Common.QuickInfo : 'Subtotal 4 from Pricing Procedure for Price Element'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KZWI4'
    Subtotal4Amount : Decimal(precision: 13) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Subtotal 5'
    @Common.QuickInfo : 'Subtotal 5 from Pricing Procedure for Price Element'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KZWI5'
    Subtotal5Amount : Decimal(precision: 13) not null;
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Subtotal 6'
    @Common.QuickInfo : 'Subtotal 6 from Pricing Procedure for Price Element'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KZWI6'
    Subtotal6Amount : Decimal(precision: 13) not null;
    @Core.Immutable : true
    @Common.IsUpperCase : true
    @Common.Label : 'Reference Document'
    @Common.Heading : 'Ref. Doc.'
    @Common.QuickInfo : 'Document Number of Reference Document'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VGBEL'
    ReferenceSDDocument : String(10);
    @Core.Immutable : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Reference Item'
    @Common.Heading : 'RefItm'
    @Common.QuickInfo : 'Item Number of the Reference Item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VGPOS'
    ReferenceSDDocumentItem : String(6);
    @Common.SAPObjectNodeTypeReference : 'SDDocumentCategory'
    @Core.Computed : true
    @Common.Label : 'Reference Document Category'
    ReferenceSDDocumentCategory : String(4);
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Process ID No.'
    @Common.Heading : 'Process ID'
    @Common.QuickInfo : 'Process Identification Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_PROCESS_ID'
    RetsMgmtProcess : String(10) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Item No. in Process'
    @Common.Heading : 'Item'
    @Common.QuickInfo : 'Item Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_PROCESS_ITEM'
    RetsMgmtProcessItem : String(6) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Refunding Status'
    @Common.QuickInfo : 'Status of Returns Refund Determination'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_FIN_STATUS'
    RetsMgmtItmCompnProcgStatus : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Logistical Status'
    @Common.Heading : 'LSts.'
    @Common.QuickInfo : 'Logistical Processing Status of a Return'
    RetsMgmtItmLogProcgStatus : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Processing Status'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_PROC_STATUS'
    RetsMgmtItmProcgStatus : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Overall Status'
    @Common.Heading : 'OS'
    @Common.QuickInfo : 'Overall Processing Status (Item)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=GBSTA'
    SDProcessStatus : String(1) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Rejection Status'
    @Common.QuickInfo : 'Rejection Status (Item)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=ABSTA_VB'
    SDDocumentRejectionStatus : String(1) not null;
    SAP__Messages : many SAP__Message not null;
    _CustomerReturn : Association to one CustomerReturn {  };
    @Common.Composition : true
    _ItemPartner : Composition of many CustomerReturnItemPartner {  };
    @Common.Composition : true
    _ItemPricingElement : Composition of many CustRetItmPrcgElmnt {  };
    _ItemProcessStep : Association to many CustRetItemProcessStep {  };
    @Common.Composition : true
    _ItemText : Composition of many CustomerReturnItemText {  };
    _VariantConfiguration : Association to one VariantConfiguration_Type {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Item Partners'
  @Common.SemanticKey : [ 'PartnerFunction', 'CustomerReturnItem', 'CustomerReturn' ]
  @Common.Messages : SAP__Messages
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.UpdateRestrictions.DeltaUpdateSupported : true
  @Capabilities.UpdateRestrictions.NonUpdatableProperties : [ 'PartnerFunction' ]
  @Capabilities.UpdateRestrictions.NonUpdatableNavigationProperties : [ '_CustomerReturn', '_Item' ]
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  @Capabilities.DeepUpdateSupport.ContentIDSupported : true
  @Capabilities.InsertRestrictions.Insertable : false
  @Core.OptimisticConcurrency : [ '_CustomerReturn/LastChangeDateTime' ]
  entity CustomerReturnItemPartner {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Customer Return'
    @Common.Heading : 'Return'
    key CustomerReturn : String(10) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Customer Return Item'
    @Common.Heading : 'Return Itm'
    key CustomerReturnItem : String(6) not null;
    @Common.SAPObjectNodeTypeReference : 'PartnerFunction'
    @Core.Immutable : true
    @Common.IsUpperCase : true
    @Common.Label : 'Partner Function'
    @Common.Heading : 'PartF'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PARVW_UNV'
    key PartnerFunction : String(2) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Customer'
    @Common.QuickInfo : 'Customer Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KUNNR'
    Customer : String(10);
    @Common.IsUpperCase : true
    @Common.Label : 'Supplier'
    @Common.QuickInfo : 'Account Number of Supplier'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LIFNR'
    Supplier : String(10);
    @Common.IsDigitSequence : true
    @Common.Label : 'Personnel Number'
    @Common.Heading : 'Pers.No.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PERNR_D'
    Personnel : String(8);
    @Common.IsDigitSequence : true
    @Common.Label : 'Contact Person'
    @Common.Heading : 'Partner'
    @Common.QuickInfo : 'Number of Contact Person'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PARNR'
    ContactPerson : String(10);
    @Core.Computed : true
    @Common.Label : 'Item-Specific Partner'
    @Common.QuickInfo : 'Partner is specific for item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SD_PARTNER_ITEM_IND'
    PartnerIsSpecificForSDDocItem : Boolean not null;
    SAP__Messages : many SAP__Message not null;
    _CustomerReturn : Association to one CustomerReturn {  };
    _Item : Association to one CustomerReturnItem {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Item Texts'
  @Common.SemanticKey : [ 'LongTextID', 'Language', 'CustomerReturnItem', 'CustomerReturn' ]
  @Common.Messages : SAP__Messages
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.FilterRestrictions.Filterable : true
  @Capabilities.FilterRestrictions.FilterExpressionRestrictions : [ { Property: LongText, AllowedExpressions: 'SearchExpression' } ]
  @Capabilities.FilterRestrictions.NonFilterableProperties : [ 'LongText' ]
  @Capabilities.SortRestrictions.NonSortableProperties : [ 'LongText' ]
  @Capabilities.UpdateRestrictions.DeltaUpdateSupported : true
  @Capabilities.UpdateRestrictions.NonUpdatableProperties : [ 'Language', 'LongTextID' ]
  @Capabilities.UpdateRestrictions.NonUpdatableNavigationProperties : [ '_CustomerReturn', '_Item' ]
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  @Capabilities.DeepUpdateSupport.ContentIDSupported : true
  @Capabilities.InsertRestrictions.Insertable : false
  @Core.OptimisticConcurrency : [ '_CustomerReturn/LastChangeDateTime' ]
  entity CustomerReturnItemText {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Customer Return'
    @Common.Heading : 'Return'
    key CustomerReturn : String(10) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Customer Return Item'
    @Common.Heading : 'Return Itm'
    key CustomerReturnItem : String(6) not null;
    @Core.Immutable : true
    @Common.Label : 'Language Key'
    @Common.Heading : 'Language'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SPRAS'
    key Language : String(2) not null;
    @Core.Immutable : true
    @Common.IsUpperCase : true
    @Common.Label : 'Text ID'
    @Common.Heading : 'ID'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=TDID'
    key LongTextID : String(4) not null;
    @Common.Label : 'String'
    LongText : String not null;
    SAP__Messages : many SAP__Message not null;
    _CustomerReturn : Association to one CustomerReturn {  };
    _Item : Association to one CustomerReturnItem {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Header Partners'
  @Common.SemanticKey : [ 'PartnerFunction', 'CustomerReturn' ]
  @Common.Messages : SAP__Messages
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.UpdateRestrictions.DeltaUpdateSupported : true
  @Capabilities.UpdateRestrictions.NonUpdatableProperties : [ 'PartnerFunction' ]
  @Capabilities.UpdateRestrictions.NonUpdatableNavigationProperties : [ '_CustomerReturn' ]
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  @Capabilities.DeepUpdateSupport.ContentIDSupported : true
  @Capabilities.InsertRestrictions.Insertable : false
  @Core.OptimisticConcurrency : [ '_CustomerReturn/LastChangeDateTime' ]
  entity CustomerReturnPartner {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Customer Return'
    @Common.Heading : 'Return'
    key CustomerReturn : String(10) not null;
    @Common.SAPObjectNodeTypeReference : 'PartnerFunction'
    @Core.Immutable : true
    @Common.IsUpperCase : true
    @Common.Label : 'Partner Function'
    @Common.Heading : 'PartF'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PARVW_UNV'
    key PartnerFunction : String(2) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Customer'
    @Common.QuickInfo : 'Customer Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KUNNR'
    Customer : String(10);
    @Common.IsUpperCase : true
    @Common.Label : 'Supplier'
    @Common.QuickInfo : 'Account Number of Supplier'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=LIFNR'
    Supplier : String(10);
    @Common.IsDigitSequence : true
    @Common.Label : 'Personnel Number'
    @Common.Heading : 'Pers.No.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PERNR_D'
    Personnel : String(8);
    @Common.IsDigitSequence : true
    @Common.Label : 'Contact Person'
    @Common.Heading : 'Partner'
    @Common.QuickInfo : 'Number of Contact Person'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=PARNR'
    ContactPerson : String(10);
    SAP__Messages : many SAP__Message not null;
    _CustomerReturn : Association to one CustomerReturn {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Header Texts'
  @Common.SemanticKey : [ 'LongTextID', 'Language', 'CustomerReturn' ]
  @Common.Messages : SAP__Messages
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.FilterRestrictions.Filterable : true
  @Capabilities.FilterRestrictions.FilterExpressionRestrictions : [ { Property: LongText, AllowedExpressions: 'SearchExpression' } ]
  @Capabilities.FilterRestrictions.NonFilterableProperties : [ 'LongText' ]
  @Capabilities.SortRestrictions.NonSortableProperties : [ 'LongText' ]
  @Capabilities.UpdateRestrictions.DeltaUpdateSupported : true
  @Capabilities.UpdateRestrictions.NonUpdatableProperties : [ 'Language', 'LongTextID' ]
  @Capabilities.UpdateRestrictions.NonUpdatableNavigationProperties : [ '_CustomerReturn' ]
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  @Capabilities.DeepUpdateSupport.ContentIDSupported : true
  @Capabilities.InsertRestrictions.Insertable : false
  @Core.OptimisticConcurrency : [ '_CustomerReturn/LastChangeDateTime' ]
  entity CustomerReturnText {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Customer Return'
    @Common.Heading : 'Return'
    key CustomerReturn : String(10) not null;
    @Core.Immutable : true
    @Common.Label : 'Language Key'
    @Common.Heading : 'Language'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SPRAS'
    key Language : String(2) not null;
    @Core.Immutable : true
    @Common.IsUpperCase : true
    @Common.Label : 'Text ID'
    @Common.Heading : 'ID'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=TDID'
    key LongTextID : String(4) not null;
    @Common.Label : 'String'
    LongText : String not null;
    SAP__Messages : many SAP__Message not null;
    _CustomerReturn : Association to one CustomerReturn {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Returns Process Steps'
  @Common.SemanticKey : [
    'ReturnsReferenceDocumentItem',
    'ReturnsReferenceDocument',
    'ReturnsDocumentItem',
    'ReturnsDocument',
    'ReturnsDocumentType',
    'RetsMgmtProcessStep',
    'RetsMgmtProcItmQtySplit',
    'CustomerReturnItem',
    'CustomerReturn'
  ]
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.InsertRestrictions.Insertable : false
  @Capabilities.DeleteRestrictions.Deletable : false
  @Capabilities.UpdateRestrictions.Updatable : false
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  entity CustRetItemProcessStep {
    @Common.IsUpperCase : true
    @Common.Label : 'Customer Return'
    @Common.Heading : 'Return'
    key CustomerReturn : String(10) not null;
    @Common.IsDigitSequence : true
    @Common.Label : 'Customer Return Item'
    @Common.Heading : 'Return Itm'
    key CustomerReturnItem : String(6) not null;
    @Common.IsDigitSequence : true
    @Common.Label : 'Split ID'
    @Common.Heading : 'Spl'
    @Common.QuickInfo : 'Split Identification Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_SPLIT_ID'
    key RetsMgmtProcItmQtySplit : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'ReturnsManagementProcessStep'
    @Common.IsUpperCase : true
    @Common.Label : 'Step ID'
    @Common.Heading : 'Step'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_STEP_ID'
    key RetsMgmtProcessStep : String(4) not null;
    @Common.SAPObjectNodeTypeReference : 'ReturnsDocumentType'
    @Common.IsUpperCase : true
    @Common.Label : 'Document Type'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_DOC_TYPE'
    key ReturnsDocumentType : String(2) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Document Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_DOC_NR'
    key ReturnsDocument : String(30) not null;
    @Common.IsDigitSequence : true
    @Common.Label : 'Document Item'
    @Common.Heading : 'Item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_DOC_ITEM'
    key ReturnsDocumentItem : String(10) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Document Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_DOC_NR'
    key ReturnsReferenceDocument : String(30) not null;
    @Common.IsDigitSequence : true
    @Common.Label : 'Document Item'
    @Common.Heading : 'Item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_DOC_ITEM'
    key ReturnsReferenceDocumentItem : String(10) not null;
    @Common.SAPObjectNodeTypeReference : 'ReturnsDocumentType'
    @Common.IsUpperCase : true
    @Common.Label : 'Document Type'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_DOC_TYPE'
    ReturnsReferenceDocumentType : String(2) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'Process ID No.'
    @Common.Heading : 'Process ID'
    @Common.QuickInfo : 'Process Identification Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_PROCESS_ID'
    RetsMgmtProcess : String(10) not null;
    @Common.IsDigitSequence : true
    @Common.Label : 'Item No. in Process'
    @Common.Heading : 'Item'
    @Common.QuickInfo : 'Item Number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_PROCESS_ITEM'
    RetsMgmtProcessItem : String(6) not null;
    @Common.SAPObjectNodeTypeReference : 'ReturnsDocumentStatus'
    @Common.IsUpperCase : true
    @Common.Label : 'Item Status'
    @Common.Heading : 'Status'
    @Common.QuickInfo : 'Status of Document Item'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSR_DOC_STATUS'
    ReturnsDocumentStatus : String(1) not null;
    @Common.SAPObjectNodeTypeReference : 'RetsMgmtProcStepExecStatus'
    @Common.IsUpperCase : true
    @Common.Label : 'Execution Stp Status'
    @Common.Heading : 'Execution Step Status'
    @Common.QuickInfo : 'Execution Step Status'
    RetsMgmtProcStepExecStatus : String(1) not null;
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Item Pricing Elements'
  @Common.SemanticKey : [
    'PricingProcedureCounter',
    'PricingProcedureStep',
    'CustomerReturnItem',
    'CustomerReturn'
  ]
  @Common.Messages : SAP__Messages
  @Capabilities.NavigationRestrictions.RestrictedProperties : [
    {
      NavigationProperty: _CustomerReturn,
      SortRestrictions: { Sortable: false },
      FilterRestrictions: { Filterable: false }
    },
    {
      NavigationProperty: _Item,
      SortRestrictions: { Sortable: false },
      FilterRestrictions: { Filterable: false }
    }
  ]
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.InsertRestrictions.RequiredProperties : [ 'ConditionType' ]
  @Capabilities.InsertRestrictions.Insertable : false
  @Capabilities.UpdateRestrictions.DeltaUpdateSupported : true
  @Capabilities.UpdateRestrictions.NonUpdatableProperties : [
    'ConditionType',
    'ConditionRateRatioSAPUnit',
    'ConditionRateRatioISOUnit'
  ]
  @Capabilities.UpdateRestrictions.NonUpdatableNavigationProperties : [ '_CustomerReturn', '_Item' ]
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  @Capabilities.DeepUpdateSupport.ContentIDSupported : true
  @Capabilities.FilterRestrictions.FilterExpressionRestrictions : [
    { Property: ConditionQuantity, AllowedExpressions: 'MultiValue' },
    { Property: ConditionBaseQuantity, AllowedExpressions: 'MultiValue' },
    { Property: ConditionQuantitySAPUnit, AllowedExpressions: 'MultiValue' },
    { Property: ConditionQuantityISOUnit, AllowedExpressions: 'MultiValue' },
    { Property: ConditionRateRatio, AllowedExpressions: 'MultiValue' },
    { Property: ConditionRateRatioSAPUnit, AllowedExpressions: 'MultiValue' },
    { Property: ConditionRateRatioISOUnit, AllowedExpressions: 'MultiValue' },
    { Property: ConditionAmount, AllowedExpressions: 'MultiValue' }
  ]
  entity CustRetItmPrcgElmnt {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Sales Document'
    @Common.Heading : 'Sales Doc.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VBELN_VA'
    key CustomerReturn : String(10) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Item'
    @Common.Heading : 'ItemNo'
    @Common.QuickInfo : 'Condition item number'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KPOSN'
    key CustomerReturnItem : String(6) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Step Number'
    @Common.Heading : 'Step'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=STUNR'
    key PricingProcedureStep : String(3) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Counter'
    @Common.Heading : 'Cntr'
    @Common.QuickInfo : 'Condition Counter'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_COND_COUNT'
    key PricingProcedureCounter : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'SalesPricingConditionType'
    @Core.Immutable : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Type'
    @Common.Heading : 'CnTy'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KSCHA'
    ConditionType : String(4) not null;
    @Common.SAPObjectNodeTypeReference : 'PriceConditionCalculationType'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Calculation Type'
    @Common.Heading : 'CalTy'
    @Common.QuickInfo : 'Calculation Type for Condition'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KRECH_LONG'
    ConditionCalculationType : String(3) not null;
    @Measures.ISOCurrency : ConditionCurrency
    @Common.Label : 'Condition Amount'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_RATE_AMOUNT'
    ConditionRateAmount : Decimal(24, 9);
    @Common.SAPObjectNodeTypeReference : 'Currency'
    @Common.IsCurrency : true
    @Common.IsUpperCase : true
    @Common.Label : 'Currency'
    @Common.Heading : 'Crcy'
    @Common.QuickInfo : 'Currency Key'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WAERS'
    ConditionCurrency : String(3) not null;
    @Measures.Unit : ConditionQuantitySAPUnit
    @Measures.UNECEUnit : ConditionQuantityISOUnit
    @Common.Label : 'Pricing Unit'
    @Common.Heading : 'per'
    @Common.QuickInfo : 'Condition Pricing Unit'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KPEIN'
    ConditionQuantity : Decimal(precision: 5);
    @Core.Computed : true
    @Measures.Unit : ConditionQuantitySAPUnit
    @Measures.UNECEUnit : ConditionQuantityISOUnit
    @Common.Label : 'Quantity'
    @Common.QuickInfo : 'Quantity of the Condition Basis'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_ELEMENT_QUANTITY'
    ConditionBaseQuantity : Decimal(24, 9);
    @Common.IsUnit : true
    @Common.Label : 'Condition Unit'
    @Common.Heading : 'UoM'
    @Common.QuickInfo : 'Condition Unit in the Document'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KVMEI'
    ConditionQuantitySAPUnit : String(3) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'ISO Condition Qty'
    @Common.Heading : 'ISO Code for Condition Quantity'
    @Common.QuickInfo : 'ISO Unit Code for Condition Quantity'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SD_CNDN_QTY_ISOUNIT'
    ConditionQuantityISOUnit : String(3) not null;
    @Measures.Unit : ConditionRateRatioSAPUnit
    @Measures.UNECEUnit : ConditionRateRatioISOUnit
    @Common.Label : 'Ratio'
    @Common.QuickInfo : 'Condition Ratio (in Percent or Per Mille)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_ELEMENT_RATIO'
    ConditionRateRatio : Decimal(24, 9);
    @Common.IsUnit : true
    @Core.Immutable : true
    @Common.Label : 'Internal UoM'
    @Common.Heading : 'MU'
    @Common.QuickInfo : 'Unit of Measurement'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSEHI'
    ConditionRateRatioSAPUnit : String(3) not null;
    @Core.Immutable : true
    @Common.IsUpperCase : true
    @Common.Label : 'ISO Unit Code for Condition Ratio'
    ConditionRateRatioISOUnit : String(3) not null;
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Condition Value'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_ELEMENT_VALUE'
    ConditionAmount : Decimal(precision: 15);
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Cndn Bs Amt'
    @Common.Heading : 'Condition Basis Amount'
    @Common.QuickInfo : 'Amount of the Condition Basis'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_BASE_AMOUNT'
    ConditionBaseAmount : Decimal(24, 9);
    @Common.SAPObjectNodeTypeReference : 'Currency'
    @Common.IsCurrency : true
    @Common.IsUpperCase : true
    @Common.Label : 'Document Currency'
    @Common.Heading : 'Crcy'
    @Common.QuickInfo : 'SD Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WAERK'
    TransactionCurrency : String(3) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Inactive Condition'
    @Common.Heading : 'Inact'
    @Common.QuickInfo : 'Condition is Inactive'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KINAK'
    ConditionInactiveReason : String(1) not null;
    @Core.Computed : true
    @Common.Label : 'Changed Manually'
    @Common.Heading : 'Man'
    @Common.QuickInfo : 'Condition Changed Manually'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KMPRS'
    ConditionIsManuallyChanged : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Statistical'
    @Common.Heading : 'Stat'
    @Common.QuickInfo : 'Condition is used for statistics'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KSTAT'
    ConditionIsForStatistics : Boolean not null;
    SAP__Messages : many SAP__Message not null;
    _CustomerReturn : Association to one CustomerReturn {  };
    _Item : Association to one CustomerReturnItem {  };
  };

  @cds.external : true
  @cds.persistence.skip : true
  @Common.Label : 'Header Pricing Elements'
  @Common.SemanticKey : [ 'PricingProcedureCounter', 'PricingProcedureStep', 'CustomerReturn' ]
  @Common.Messages : SAP__Messages
  @Capabilities.NavigationRestrictions.RestrictedProperties : [
    {
      NavigationProperty: _CustomerReturn,
      SortRestrictions: { Sortable: false },
      FilterRestrictions: { Filterable: false }
    }
  ]
  @Capabilities.SearchRestrictions.Searchable : false
  @Capabilities.InsertRestrictions.RequiredProperties : [ 'ConditionType' ]
  @Capabilities.InsertRestrictions.Insertable : false
  @Capabilities.UpdateRestrictions.DeltaUpdateSupported : true
  @Capabilities.UpdateRestrictions.NonUpdatableProperties : [
    'ConditionType',
    'ConditionRateRatioSAPUnit',
    'ConditionRateRatioISOUnit'
  ]
  @Capabilities.UpdateRestrictions.NonUpdatableNavigationProperties : [ '_CustomerReturn' ]
  @Capabilities.UpdateRestrictions.QueryOptions.SelectSupported : true
  @Capabilities.DeepUpdateSupport.ContentIDSupported : true
  @Capabilities.FilterRestrictions.FilterExpressionRestrictions : [
    { Property: ConditionQuantity, AllowedExpressions: 'MultiValue' },
    { Property: ConditionBaseQuantity, AllowedExpressions: 'MultiValue' },
    { Property: ConditionQuantitySAPUnit, AllowedExpressions: 'MultiValue' },
    { Property: ConditionQuantityISOUnit, AllowedExpressions: 'MultiValue' },
    { Property: ConditionRateRatio, AllowedExpressions: 'MultiValue' },
    { Property: ConditionRateRatioSAPUnit, AllowedExpressions: 'MultiValue' },
    { Property: ConditionRateRatioISOUnit, AllowedExpressions: 'MultiValue' },
    { Property: ConditionAmount, AllowedExpressions: 'MultiValue' }
  ]
  entity CustRetPricingElement {
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Sales Document'
    @Common.Heading : 'Sales Doc.'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VBELN_VA'
    key CustomerReturn : String(10) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Step Number'
    @Common.Heading : 'Step'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=STUNR'
    key PricingProcedureStep : String(3) not null;
    @Core.Computed : true
    @Common.IsDigitSequence : true
    @Common.Label : 'Counter'
    @Common.Heading : 'Cntr'
    @Common.QuickInfo : 'Condition Counter'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_COND_COUNT'
    key PricingProcedureCounter : String(3) not null;
    @Common.SAPObjectNodeTypeReference : 'SalesPricingConditionType'
    @Core.Immutable : true
    @Common.IsUpperCase : true
    @Common.Label : 'Condition Type'
    @Common.Heading : 'CnTy'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KSCHA'
    ConditionType : String(4) not null;
    @Common.SAPObjectNodeTypeReference : 'PriceConditionCalculationType'
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Calculation Type'
    @Common.Heading : 'CalTy'
    @Common.QuickInfo : 'Calculation Type for Condition'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KRECH_LONG'
    ConditionCalculationType : String(3) not null;
    @Measures.ISOCurrency : ConditionCurrency
    @Common.Label : 'Condition Amount'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_RATE_AMOUNT'
    ConditionRateAmount : Decimal(24, 9);
    @Common.SAPObjectNodeTypeReference : 'Currency'
    @Common.IsCurrency : true
    @Common.IsUpperCase : true
    @Common.Label : 'Currency'
    @Common.Heading : 'Crcy'
    @Common.QuickInfo : 'Currency Key'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WAERS'
    ConditionCurrency : String(3) not null;
    @Measures.Unit : ConditionQuantitySAPUnit
    @Measures.UNECEUnit : ConditionQuantityISOUnit
    @Common.Label : 'Pricing Unit'
    @Common.Heading : 'per'
    @Common.QuickInfo : 'Condition Pricing Unit'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KPEIN'
    ConditionQuantity : Decimal(precision: 5);
    @Core.Computed : true
    @Measures.Unit : ConditionQuantitySAPUnit
    @Measures.UNECEUnit : ConditionQuantityISOUnit
    @Common.Label : 'Quantity'
    @Common.QuickInfo : 'Quantity of the Condition Basis'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_ELEMENT_QUANTITY'
    ConditionBaseQuantity : Decimal(24, 9);
    @Common.IsUnit : true
    @Common.Label : 'Condition Unit'
    @Common.Heading : 'UoM'
    @Common.QuickInfo : 'Condition Unit in the Document'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KVMEI'
    ConditionQuantitySAPUnit : String(3) not null;
    @Common.IsUpperCase : true
    @Common.Label : 'ISO Condition Qty'
    @Common.Heading : 'ISO Code for Condition Quantity'
    @Common.QuickInfo : 'ISO Unit Code for Condition Quantity'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=SD_CNDN_QTY_ISOUNIT'
    ConditionQuantityISOUnit : String(3) not null;
    @Measures.Unit : ConditionRateRatioSAPUnit
    @Measures.UNECEUnit : ConditionRateRatioISOUnit
    @Common.Label : 'Ratio'
    @Common.QuickInfo : 'Condition Ratio (in Percent or Per Mille)'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_ELEMENT_RATIO'
    ConditionRateRatio : Decimal(24, 9);
    @Common.IsUnit : true
    @Core.Immutable : true
    @Common.Label : 'Internal UoM'
    @Common.Heading : 'MU'
    @Common.QuickInfo : 'Unit of Measurement'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=MSEHI'
    ConditionRateRatioSAPUnit : String(3) not null;
    @Core.Immutable : true
    @Common.IsUpperCase : true
    @Common.Label : 'ISO Unit Code for Condition Ratio'
    ConditionRateRatioISOUnit : String(3) not null;
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Condition Value'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_ELEMENT_VALUE'
    ConditionAmount : Decimal(precision: 15);
    @Core.Computed : true
    @Measures.ISOCurrency : TransactionCurrency
    @Common.Label : 'Cndn Bs Amt'
    @Common.Heading : 'Condition Basis Amount'
    @Common.QuickInfo : 'Amount of the Condition Basis'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=VFPRC_BASE_AMOUNT'
    ConditionBaseAmount : Decimal(24, 9);
    @Common.SAPObjectNodeTypeReference : 'Currency'
    @Common.IsCurrency : true
    @Common.IsUpperCase : true
    @Common.Label : 'Document Currency'
    @Common.Heading : 'Crcy'
    @Common.QuickInfo : 'SD Document Currency'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=WAERK'
    TransactionCurrency : String(3) not null;
    @Core.Computed : true
    @Common.IsUpperCase : true
    @Common.Label : 'Inactive Condition'
    @Common.Heading : 'Inact'
    @Common.QuickInfo : 'Condition is Inactive'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KINAK'
    ConditionInactiveReason : String(1) not null;
    @Core.Computed : true
    @Common.Label : 'Changed Manually'
    @Common.Heading : 'Man'
    @Common.QuickInfo : 'Condition Changed Manually'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KMPRS'
    ConditionIsManuallyChanged : Boolean not null;
    @Core.Computed : true
    @Common.Label : 'Statistical'
    @Common.Heading : 'Stat'
    @Common.QuickInfo : 'Condition is used for statistics'
    @Common.DocumentationRef : 'urn:sap-com:documentation:key?=type=DE&id=KSTAT'
    ConditionIsForStatistics : Boolean not null;
    SAP__Messages : many SAP__Message not null;
    _CustomerReturn : Association to one CustomerReturn {  };
  };
};

