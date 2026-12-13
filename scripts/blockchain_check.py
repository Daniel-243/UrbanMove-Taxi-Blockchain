import json
import urllib.request

RPC_URL = "http://127.0.0.1:7545"

def rpc_request(method, params=None):
    data = json.dumps({
        "jsonrpc": "2.0",
        "method": method,
        "params": params or [],
        "id": 1
    }).encode()

    request = urllib.request.Request(
        RPC_URL,
        data=data,
        headers={"Content-Type": "application/json"}
    )

    with urllib.request.urlopen(request, timeout=5) as response:
        result = json.load(response)
        return result["result"]

print("UrbanMove Blockchain Verification")
print("Chain ID:", int(rpc_request("eth_chainId"), 16))
print("Current block:", int(rpc_request("eth_blockNumber"), 16))

accounts = rpc_request("eth_accounts")

print("Total accounts:", len(accounts))

roles = ["Passenger", "Driver"]

for role, account in zip(roles, accounts[:2]):
    balance = rpc_request("eth_getBalance", [account, "latest"])
    balance_eth = int(balance, 16) / 10**18

    print("\nRole:", role)
    print("Address:", account)
    print("Balance:", balance_eth, "ETH")

print("\nBlockchain verification completed.")