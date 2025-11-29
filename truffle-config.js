module.exports = {
	// ✅ Custom path for your Solidity files
	contracts_directory: "./smart-contract",
	// ✅ Custom path for build output (ABI)
	contracts_build_directory: "./src/abis",
  
	networks: {
	  development: {
		host: "127.0.0.1",
		port: 7545,
		network_id: "5777",
	  },
	},
  
	compilers: {
	  solc: {
		version: "0.8.19", // Using 0.8.19 for better Ganache compatibility
		optimizer: {
		  enabled: true,
		  runs: 200,
		},
	  },
	},
  };
  