String idToken = 'your_id_token_here'; // Replace with your actual ID token

// CHANGE: Data type must be Auth.JWT
Auth.JWT decodedJwt = Auth.JWTUtil.parseJWTFromStringWithoutValidation(idToken);

// Standard claims can be retrieved using native getters
String userId = decodedJwt.getSub();
String issuer = decodedJwt.getIss();

// Custom or additional claims (like email, roles) are pulled from a Map
Map<String, Object> allClaims = decodedJwt.getAdditionalClaims();
String email = (String) allClaims.get('email');

System.debug('User ID: ' + userId);
System.debug('Email: ' + email);