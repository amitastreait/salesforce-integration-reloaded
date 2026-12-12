public class CustomMetadataDeployer implements Metadata.DeployCallback {
    
    public static void upsertConfig(String devName, String masterLabel){
        Metadata.CustomMetadata record = new Metadata.CustomMetadata();
        record.fullName = 'Org_Default_Metadata__mdt.'+devName;
        record.label = masterLabel;
        
        Metadata.CustomMetadataValue enabledVal = new Metadata.CustomMetadataValue();
        enabledVal.field = 'Is_Enabled__c';
        enabledVal.value = False;
        
        Metadata.CustomMetadataValue enabledVal1 = new Metadata.CustomMetadataValue();
        enabledVal1.field = 'Enabled_Date__c';
        enabledVal1.value = System.today().addMonths(-3);
        
        record.values.add(enabledVal);
        record.values.add(enabledVal1);
        
        Metadata.DeployContainer container = new Metadata.DeployContainer();
        container.addMetadata(record);
        
        CustomMetadataDeployer callback = new CustomMetadataDeployer();
        Metadata.Operations.enqueueDeployment(container, callback);
        
    }

    public void handleResult(Metadata.DeployResult result, Metadata.DeployCallbackContext context) {
        if (result.status == Metadata.DeployStatus.Succeeded) {
            System.debug('Custom metadata deployment succeeded: ' + result.id);
        } else {
            System.debug('Custom metadata deployment failed: ' + result.status);
        }
    }
}