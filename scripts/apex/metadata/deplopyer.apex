List<DynamicCustomMetadataDeployer.MetadataRecordInput> payload = new List<DynamicCustomMetadataDeployer.MetadataRecordInput>();

// Record 1
payload.add(new DynamicCustomMetadataDeployer.MetadataRecordInput(
    'Feature_Toggle__mdt',
    'Beta_Checkout',
    'Beta Checkout',
    new Map<String, Object>{
        'Is_Enabled__c' => true,
        'Max_Retries__c' => 3,
        'Launch_Date__c' => Date.today()
    }
));

// Record 2 (different metadata type and fields in the same batch)
payload.add(new DynamicCustomMetadataDeployer.MetadataRecordInput(
    'API_Config__mdt',
    'Payment_Gateway',
    'Payment Gateway',
    new Map<String, Object>{
        'Endpoint_URL__c' => 'https://api.pantherschools.com',
        'Timeout_Ms__c' => 5000
    }
));

Id deploymentId = DynamicCustomMetadataDeployer.deployRecords(payload);