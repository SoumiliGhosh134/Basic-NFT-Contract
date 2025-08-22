;; Basic NFT Contract
;; A simple Non-Fungible Token implementation with mint and transfer functionality

;; Define the NFT
(define-non-fungible-token basic-nft uint)

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-token-owner (err u101))
(define-constant err-token-exists (err u102))
(define-constant err-token-not-found (err u103))

;; Data variables
(define-data-var last-token-id uint u0)

;; Token metadata map
(define-map token-metadata uint {
  name: (string-ascii 64),
  description: (string-ascii 256),
  image-uri: (string-ascii 256)
})

;; Mint function - Create new NFTs (only owner can mint)
(define-public (mint (recipient principal) (name (string-ascii 64)) (description (string-ascii 256)) (image-uri (string-ascii 256)))
  (let ((token-id (+ (var-get last-token-id) u1)))
    (begin
      ;; Only contract owner can mint
      (asserts! (is-eq tx-sender contract-owner) err-owner-only)
      
      ;; Mint the NFT to recipient
      (try! (nft-mint? basic-nft token-id recipient))
      
      ;; Store metadata
      (map-set token-metadata token-id {
        name: name,
        description: description,
        image-uri: image-uri
      })
      
      ;; Update last token ID
      (var-set last-token-id token-id)
      
      (ok token-id))))

;; Transfer function - Transfer NFT ownership
(define-public (transfer (token-id uint) (sender principal) (recipient principal))
  (begin
    ;; Check if sender owns the token or is authorized
    (asserts! (is-eq (unwrap! (nft-get-owner? basic-nft token-id) err-token-not-found) sender) err-not-token-owner)
    (asserts! (or (is-eq tx-sender sender) (is-eq contract-caller sender)) err-not-token-owner)
    
    ;; Transfer the NFT
    (try! (nft-transfer? basic-nft token-id sender recipient))
    
    (ok true)))

;; Read-only functions

;; Get token owner
(define-read-only (get-owner (token-id uint))
  (ok (nft-get-owner? basic-nft token-id)))

;; Get token metadata
(define-read-only (get-token-metadata (token-id uint))
  (ok (map-get? token-metadata token-id)))

;; Get last token ID (total supply indicator)
(define-read-only (get-last-token-id)
  (ok (var-get last-token-id)))

;; Get token URI (returns image URI from metadata)
(define-read-only (get-token-uri (token-id uint))
  (match (map-get? token-metadata token-id)
    metadata (ok (some (get image-uri metadata)))
    (ok none)))