# Certificats de CA

Dépose ici les certificats **publics** de tes autorités de certification
(`.crt`, `.pem` ou `.cer`, au format PEM ou DER), puis référence-les dans `modules.nix` :

```nix
certificates = [
  ./certs/home-lan.crt
];
```

La liste est appliquée :

- au magasin de confiance du système (`services.certificates`, `nixos-rebuild`) ;
- à chaque navigateur activé (`services.apps.browser.trustedCertificates`, `home-manager switch`).

Règles :

- Ne dépose **jamais** de clé privée (`*.key`) : ce dépôt est public (le build du système refuse un fichier qui en contient une).
- Avec les flakes, un fichier non suivi par git est invisible : `git add certs/home-lan.crt`.
- Il faut le certificat de la **CA** qui signe tes sites, pas celui d'un site.
