;; traspaso.clar
;; Contrato simple para transferir STX entre wallets
;; Cualquier usuario puede enviar STX a otra direccion

(define-constant ERR_INSUF_BALANCE u100)
(define-constant ERR_TRANSFER_FAILED u101)
(define-constant ERR_INVALID_AMOUNT u102)

;; Funcion principal para transferir STX
;; Permite a cualquier usuario enviar STX desde su wallet a otra direccion
(define-public (transfer-stx (recipient principal) (amount uint))
  (begin
    ;; Validar que el monto sea mayor a 0
    (asserts! (> amount u0) (err ERR_INVALID_AMOUNT))
    
    ;; Transferir STX del remitente (tx-sender) al destinatario
    (match (stx-transfer? amount tx-sender recipient)
      success (ok {sender: tx-sender, recipient: recipient, amount: amount})
      error (err ERR_TRANSFER_FAILED))))

;; Funcion read-only para verificar el balance de una direccion
(define-read-only (get-balance (address principal))
  (ok (stx-get-balance address)))

;; Funcion read-only para obtener informacion del ultimo remitente
(define-read-only (get-sender-info)
  (ok tx-sender))
