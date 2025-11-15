 include .env

MYADDR := 0x0571235134dc15a00f02916987c2c16b5fc52e2a
LOC_URL := http://127.0.0.1:8545
LOC_PK := 

 deploy-registry:
	@echo "Desplegando Registry en $(RPC_URL)..."
	forge script script/deployRegistry.s.sol:DeployRegistry \
		--rpc-url $(RPC_URL) \
		--private-key $(POL_METMAS_PK) \
		--chain-id 420420422\
		--broadcast \

nonce: 
		cast nonce $(MYADDR) --rpc-url $(RPC_URL)

balance:
	cast balance 0x0571235134dc15a00f02916987c2c16b5fc52e2a --rpc-url $(RPC_URL)


#local setup

deployAnvil:
		forge script script/deployRegistry.s.sol:DeployRegistry \
		--rpc-url $(LOC_URL) \
		--private-key $(POL_METMAS_PK) \
		--chain-id 420420422\
		--broadcast \

