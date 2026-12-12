public class DynamicCustomMetadataDeployer implements Metadata.DeployCallback {

    public class MetadataRecordInput {
        public String metadataTypeApiName; // e.g., 'Feature_Toggle__mdt'
        public String developerName;       // e.g., 'Enable_New_UI'
        public String masterLabel;         // e.g., 'Enable New UI'
        public Map<String, Object> fieldValues; // Key: Field API Name, Value: Field Value

        public MetadataRecordInput(String metadataTypeApiName, String developerName, String masterLabel,  Map<String, Object> fieldValues) {
            this.metadataTypeApiName = metadataTypeApiName;
            this.developerName = developerName;
            this.masterLabel = masterLabel;
            this.fieldValues = fieldValues;
        }
    }

    public static Id deployRecords(List<MetadataRecordInput> records) {
        Metadata.DeployContainer container = new Metadata.DeployContainer();

        for (MetadataRecordInput item : records) {
            Metadata.CustomMetadata cmdtRecord = new Metadata.CustomMetadata();
            cmdtRecord.fullName = item.metadataTypeApiName + '.' + item.developerName;
            cmdtRecord.label = item.masterLabel;

            // Dynamically map all fields and values
            if (item.fieldValues != null) {
                for (String fieldApiName : item.fieldValues.keySet()) {
                    Metadata.CustomMetadataValue customField = new Metadata.CustomMetadataValue();
                    customField.field = fieldApiName;
                    customField.value = item.fieldValues.get(fieldApiName);
                    cmdtRecord.values.add(customField);
                }
            }
            container.addMetadata(cmdtRecord);
        }
        
        if (container.getMetadata().isEmpty()) {
            return null;
        }
        return Metadata.Operations.enqueueDeployment(container, new DynamicCustomMetadataDeployer());
    }

    private static final Integer LONG_TEXT_MAX = 32768;

    public void handleResult(Metadata.DeployResult result, Metadata.DeployCallbackContext context) {
        List<String> errors = new List<String>();

        if (result.status == Metadata.DeployStatus.Succeeded) {
            System.debug('Deployment succeeded. Job ID: ' + result.id);
        } else {
            if (String.isNotBlank(result.errorMessage)) {
                errors.add(result.errorMessage);
            }
            if (result.details != null && result.details.componentFailures != null) {
                for (Metadata.DeployMessage failure : result.details.componentFailures) {
                    String message = failure.fullName + ' -> ' + failure.problem;
                    System.debug('Failed: ' + message);
                    errors.add(message);
                }
            }
        }

        MetadataDeploymentResult__e deployResultEvent = new MetadataDeploymentResult__e(
            JobId__c = result.id,
            Status__c = String.valueOf(result.status),
            Payload__c = String.valueOf(JSON.serialize(result.details)).abbreviate(LONG_TEXT_MAX),
            ErrorMessage__c = errors.isEmpty() ? null : String.join(errors, '\n').abbreviate(LONG_TEXT_MAX)
        );

        Database.SaveResult sr = EventBus.publish(deployResultEvent);
        if (!sr.isSuccess()) {
            System.debug(LoggingLevel.ERROR, 'Error publishing MetadataDeploymentResult__e: ' + JSON.serialize(sr.getErrors()));
        }
    }
}