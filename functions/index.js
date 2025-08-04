const functions = require("firebase-functions");
const axios = require("axios");
const crypto = require("crypto");

exports.initia

ShopifyOAuth = functions.https.onCall(async (data, context) => {
  try {
    // Generate PKCE parameters
    const codeVerifier = generateCodeVerifier();
    const codeChallenge = await generateCodeChallenge(codeVerifier);
    const state = generateState();

    const shopDomain = "https://shopify.com/authentication/78993424663/oauth/authorize";
    const clientId = "shp_f3521cc6-597d-4d77-ae4d-2c70c08af01d";
    const redirectUri = "shop.78993424663.app://callback";

    // Construct Authorization URL
    const authorizationUrl = `${shopDomain}?` +
      `client_id=${clientId}` +
      `&scope=openid%20email%20customer-account-api:full` +
      `&redirect_uri=${encodeURIComponent(redirectUri)}` +
      `&response_type=code` +
      `&state=${state}` +
      `&code_challenge=${codeChallenge}` +
      `&code_challenge_method=S256`;


    console.log(authorizationUrl);
    console.log(codeVerifier);
    console.log(state);

    return {
      authorizationUrl,
      codeVerifier,
      state,
    };
  }

  catch (error) {
    console.error("OAuth Initiation Error:", error);
    throw new functions.https.HttpsError("internal", "Failed to initiate OAuth");
  }
});



exports.exchangeOAuthCode = functions.https.onCall(async (data, context) => {
  const { code, codeVerifier } = data;

  try {
    const tokenUrl = "https://shopify.com/authentication/78993424663/oauth/token";
    const clientId = "shp_f3521cc6-597d-4d77-ae4d-2c70c08af01d";
    const redirectUri = "shop.78993424663.app://callback";

    // Construct the query parameters
    const params = new URLSearchParams({
      grant_type: "authorization_code",
      client_id: clientId,
      redirect_uri: redirectUri,
      code: code,
      code_verifier: codeVerifier,
    });

    console.log(`${tokenUrl}?${params.toString()}`);
    // Make the request with query parameters
    const response = await axios.post(`${tokenUrl}?${params.toString()}`);



    return {
      accessToken: response.data.access_token,
      refreshToken: response.data.refresh_token,
      expiresIn: response.data.expires_in,
    };
  } catch (error) {
    console.error("Token Exchange Error:", error);
    throw new functions.https.HttpsError("internal", "Failed to exchange OAuth code");
  }
});


// Utility Functions
function generateCodeVerifier() {
  return crypto.randomBytes(32).toString("base64")
    .replace(/\+/g, "-")
    .replace(/\//g, "_")
    .replace(/=/g, "");
}

async function generateCodeChallenge(codeVerifier) {
  const hash = crypto.createHash("sha256").update(codeVerifier).digest("base64");
  return base64UrlEncode(hash);
}

function base64UrlEncode(str) {
  return str.replace(/\+/g, "-").replace(/\//g, "_").replace(/=/g, "");
}

function generateState() {
  return crypto.randomBytes(16).toString("hex");
}
// Update Apdaty Paymen of the user


