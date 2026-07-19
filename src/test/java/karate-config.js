function fn() {
  var env = karate.env;
  karate.log('karate.env is:', env);

  var config = {
    baseUrl: 'https://jsonplaceholder.typicode.com'
  };

  // example of environment switching - swap in your real staging/prod URLs here
  if (env == 'staging') {
    config.baseUrl = 'https://staging-api.example.com'; // replace with a real staging URL
  } else if (env == 'prod') {
    config.baseUrl = 'https://api.example.com'; // replace with a real prod URL
  }

  return config;
}