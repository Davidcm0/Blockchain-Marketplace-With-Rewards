# 🛒 Marketplace Web3 con Sistema de Recompensas en Tokens

## 📌 Descripción General

Este proyecto implementa un **Marketplace descentralizado (on-chain)** donde:

- Los **vendedores** pueden publicar productos y retirar sus beneficios.
- Los **usuarios** pueden comprar productos pagando en Ether.
- Por cada compra, los usuarios reciben **tokens de recompensa**.
- Cuantos más tokens acumulan, **mayor descuento** obtienen en futuras compras.
- El Marketplace almacena el **historial de compras por usuario**.
- La arquitectura utiliza varios smart contracts que se comunican entre sí:  
  `Marketplace.sol`, `Vendor.sol` y `Token.sol`.

Este proyecto es ideal para aprender:
- Conexión entre Smart Contracts
- Envío y recepción de Ether
- Uso de `receive()` y `fallback()`
- Uso de `call{value: ...}`
- AccessControl
- Diseño de una economía interna (tokenomics)
- Patrones de seguridad básicos

---

## 🏗 Arquitectura del Sistema


┌────────────────────┐
│ Token.sol (ERC20)  │
│ - mint(to, amount) │
└──────────┬─────────┘
│
│ Mint de tokens
│ por compra
▼
┌────────────────────┐
│ Marketplace.sol    │
│ - addProduct       │
│ - buyProduct       │
│ - calcularDescuento|
│ - historialCompras │
└──────────┬─────────┘
│
│ Enviar Ether
▼
┌────────────────────┐
│ Vendor.sol         │
│ - receive() payable│
│ - withdraw()       │
└────────────────────┘


---

# 🧩 Contratos del Proyecto

---

## 📦 Marketplace.sol

Funciones principales:

- Registrar productos
- Comprar productos
- Enviar Ether al vendedor
- Mint de tokens al comprador
- Calcular descuentos según tokens acumulados
- Guardar historial de compras
- Obtener productos por ID

---

## 💰 Token.sol (ERC20)

- ERC20 estándar
- Función `mint()` llamada por el Marketplace
- Los tokens permiten:
  - descuentos
  - gamificación
  - recompensas internas

---

## 🧺 Vendor.sol

- Cada vendedor tiene un contrato propio
- Recibe Ether automáticamente vía `receive()`
- Emite eventos de depósito
- Permite retirar fondos a la wallet del vendedor

---

# 🎯 Tokenomics del Marketplace

El Marketplace recompensa a los compradores con tokens según el monto gastado.

### Tabla de descuentos

| Tokens Acumulados | Descuento |
|-------------------|-----------|
| 0–9               | 0%        |
| 10–49             | 5%        |
| 50–99             | 10%       |
| 100+              | 20%       |

---

