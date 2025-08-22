@RestResource(urlMapping='/helloapi/*')
global with sharing class HelloAPI {

    @HttpGet
    global static String sayHello() {
        return 'Hello! My Name is PAPA MISHRA';
        
    }
}