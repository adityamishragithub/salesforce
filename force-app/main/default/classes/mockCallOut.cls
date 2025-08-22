public class mockCallOut {
    public static string mockCallOut() {
        http http = new http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('http://demo1321768.mockable.io/case');
        request.setMethod('GET');
        HttpResponse response = http.send(request);
        system.debug('responseBody '+response.getBody());
        return response.getBody();

    }

}