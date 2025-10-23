# Contrato de Transferencia STX - Traspaso V2

Contrato inteligente en Clarity 3 para la blockchain Stacks que permite a cualquier usuario transferir STX de su wallet a otra direccion de forma simple y directa.

## 📋 Descripcion

Este contrato simplificado permite:
- ✅ Transferir STX desde cualquier wallet conectada
- ✅ Sin restricciones de owner o administrador
- ✅ Validacion de montos (debe ser mayor a 0)
- ✅ Consulta de balances de cualquier direccion
- ✅ Totalmente descentralizado

## 🏗️ Estructura del Proyecto

```
mi-proyecto/
├── contracts/
│   └── traspaso-v2.clar         # Contrato principal
├── deployments/
│   ├── default.testnet-plan.yaml # Plan de deployment Testnet
│   ├── default.simnet-plan.yaml  # Plan de deployment Simnet
│   └── default.devnet-plan.yaml  # Plan de deployment Devnet
├── settings/
│   ├── Testnet.toml              # Configuracion Testnet
│   ├── Devnet.toml               # Configuracion Devnet
│   └── Mainnet.toml              # Configuracion Mainnet
├── tests/
│   └── hola-mundo.test.ts        # Tests unitarios
├── Clarinet.toml                 # Configuracion del proyecto
├── package.json                  # Dependencias Node.js
└── README.md                     # Este archivo
```

## 🚀 Deployment

### Prerequisitos

1. **Instalar Clarinet**:
   ```bash
   # Windows (con Chocolatey)
   choco install clarinet
   
   # macOS/Linux
   brew install clarinet
   ```

2. **Configurar Wallet Testnet**:
   - Necesitas una wallet con STX en Testnet
   - Obtener testnet STX desde: https://explorer.hiro.so/sandbox/faucet

### Paso 1: Verificar el Contrato

```bash
# Validar sintaxis del contrato
clarinet check
```

Deberias ver:
```
✔ 1 contract checked
```

### Paso 2: Generar Plan de Deployment

```bash
# Para Testnet con estrategia de bajo costo
clarinet deployments generate --testnet --low-cost

# Otras opciones de costo:
# --medium-cost (costo medio)
# --high-cost (costo alto, mas rapido)
# --manual-cost (especificar manualmente)
```

Esto genera/actualiza el archivo `deployments/default.testnet-plan.yaml`

### Paso 3: Aplicar Deployment a Testnet

```bash
clarinet deployments apply --testnet
```

El proceso:
1. Muestra el plan de deployment
2. Solicita confirmacion (`Continue [Y/n]?`)
3. Publica el contrato en Testnet
4. Retorna la direccion del contrato desplegado

**Ejemplo de salida exitosa:**
```
✔ Transactions successfully confirmed on Testnet
Contract deployed: ST3AQ7KXWA7KGQ67EX2MFYR1E3231B9S4KY6EFB1R.traspaso-v2
```

### Paso 4: Verificar Deployment

Visita Stacks Explorer para ver tu contrato:
```
https://explorer.hiro.so/txid/[TRANSACTION_ID]?chain=testnet
```

## 🔧 Funciones del Contrato

### `transfer-stx` (Public)

Transfiere STX del remitente a un destinatario.

**Parametros:**
- `recipient` (principal): Direccion de la wallet destino
- `amount` (uint): Cantidad de microSTX a transferir (1 STX = 1,000,000 microSTX)

**Ejemplo:**
```clarity
(contract-call? .traspaso-v2 transfer-stx 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM u1000000)
```

**Respuesta exitosa:**
```clarity
(ok {sender: tx-sender, recipient: 'ST1...', amount: u1000000})
```

**Codigos de error:**
- `u102` (ERR_INVALID_AMOUNT): El monto debe ser mayor a 0
- `u101` (ERR_TRANSFER_FAILED): La transferencia fallo (balance insuficiente u otro error)

### `get-balance` (Read-Only)

Consulta el balance de STX de una direccion.

**Parametros:**
- `address` (principal): Direccion a consultar

**Ejemplo:**
```clarity
(contract-call? .traspaso-v2 get-balance 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM)
```

**Respuesta:**
```clarity
(ok u5000000) ;; Balance en microSTX
```

### `get-sender-info` (Read-Only)

Retorna la direccion del usuario que llama la funcion.

**Ejemplo:**
```clarity
(contract-call? .traspaso-v2 get-sender-info)
```

## 🧪 Testing

### Tests Locales con Simnet

```bash
# Instalar dependencias
npm install

# Ejecutar tests
npm test
```

### Testing Manual en Consola Clarinet

```bash
clarinet console
```

Comandos de ejemplo:
```clarity
;; Transferir 1 STX
(contract-call? .traspaso-v2 transfer-stx 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM u1000000)

;; Ver balance
(contract-call? .traspaso-v2 get-balance tx-sender)
```

## 🌐 Interaccion desde Frontend

Para interactuar con el contrato desde una aplicacion web, usa **Stacks.js**:

### Instalacion

```html
<!-- Via CDN -->
<script src="https://unpkg.com/@stacks/connect@8.1.9/dist/connect.js"></script>
<script src="https://unpkg.com/@stacks/core@2.14.0/dist/core.js"></script>
```

### Ejemplo de Codigo

```javascript
import { openContractCall } from '@stacks/connect';
import { uintCV, principalCV } from '@stacks/core';

// Configuracion
const CONTRACT_ADDRESS = 'ST3AQ7KXWA7KGQ67EX2MFYR1E3231B9S4KY6EFB1R';
const CONTRACT_NAME = 'traspaso-v2';
const NETWORK = 'testnet';

// Transferir STX
async function transferSTX(recipient, amount) {
  const options = {
    network: NETWORK,
    contractAddress: CONTRACT_ADDRESS,
    contractName: CONTRACT_NAME,
    functionName: 'transfer-stx',
    functionArgs: [
      principalCV(recipient),
      uintCV(amount * 1000000) // Convertir STX a microSTX
    ],
    onFinish: (data) => {
      console.log('Transaction ID:', data.txId);
    }
  };
  
  await openContractCall(options);
}

// Uso
transferSTX('ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM', 1); // Transferir 1 STX
```

## 📊 Informacion del Deployment

### Testnet Actual
- **Red**: Testnet
- **Contrato**: `ST3AQ7KXWA7KGQ67EX2MFYR1E3231B9S4KY6EFB1R.traspaso-v2`
- **API Endpoint**: `https://api.testnet.hiro.so`
- **Explorer**: https://explorer.hiro.so/?chain=testnet

### Costos de Gas
- **Publicacion del contrato**: ~0.010 STX
- **Llamada a transfer-stx**: ~0.0001-0.001 STX (variable)

## ⚠️ Notas Importantes

1. **Inmutabilidad**: Los contratos en Stacks son inmutables. Una vez desplegados, no se pueden modificar.
2. **Versionamiento**: Si necesitas actualizar el contrato, debes desplegarlo con un nuevo nombre (ej: `traspaso-v3`).
3. **Error "ContractAlreadyExists"**: Si intentas desplegar un contrato con un nombre que ya existe, cambia el nombre en `Clarinet.toml`.
4. **MicroSTX**: Todas las cantidades se manejan en microSTX (1 STX = 1,000,000 microSTX).

## 🔒 Seguridad

- ✅ Validacion de montos positivos
- ✅ Sin vulnerabilidades de reentrancy (Clarity es seguro por diseno)
- ✅ Sin puntos de centralizacion (no hay owner)
- ✅ Transferencias atomicas (todo o nada)

## 📚 Recursos Adicionales

- [Documentacion de Clarity](https://docs.stacks.co/clarity)
- [Clarinet Documentation](https://docs.hiro.so/clarinet)
- [Stacks.js SDK](https://github.com/hirosystems/stacks.js)
- [Stacks Testnet Faucet](https://explorer.hiro.so/sandbox/faucet)
- [Stacks Explorer](https://explorer.hiro.so/)

## 👨‍💻 Autor

**jhamil**

## 📄 Licencia

Este proyecto es de codigo abierto.

---

**¿Necesitas ayuda?** Abre un issue en el repositorio o consulta la documentacion oficial de Stacks.
