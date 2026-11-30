const symbols = <String>[
  'AAME', 'ABM', 'ABT', 'ACU', 'ADM', 'ADP', 'AE', 'AFL', 'AIM', 'AIT',
  'ALCO', 'ALX', 'AP', 'APA', 'APD', 'ASA', 'ASB', 'AVT', 'AWR', 'AXR',
];

const baseUrl = String.fromEnvironment('BASE_URL', defaultValue: 'http://localhost:5001');

const pollInterval = Duration(milliseconds: 200); // for the watch loop