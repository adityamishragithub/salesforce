@RestResource(urlMapping='/CreateContact/*')
global with sharing class CreateContact{
    global class ContactRequest{
        public string FirstName;
        public string LastName;
        public string Email;
    }
    @HttpPost
    global static string createContact(){
        RestRequest req = RestContext.request;
        RestResponse res = RestContext.response;
        List<ContactRequest> inputs = 
            (List<ContactRequest>) JSON.deserialize(req.requestBody.toString(), List<ContactRequest>.class);
        
        List<Contact>contactToInsert = new List<Contact>();
        
        for(ContactRequest con : inputs){
            try{
                Contact c = new contact(
                    FirstName=con.FirstName,
                    LastName=con.LastName,
                    Email=con.Email
                );
                contactToInsert.add(c);
            }
            catch(exception e){
                return e.getMessage();
            }
            
        }
        
        insert contactToInsert;
        
        return 'Contact created successfully ';
    }
}