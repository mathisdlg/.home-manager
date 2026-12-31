# Certificats d'autorités (CA) approuvés sur toute la machine.
#
# Ajoute chaque certificat au magasin de confiance du système
# (/etc/ssl/certs/ca-certificates.crt, p11-kit, ...) : curl, git, python, Java,
# les clients de messagerie, etc. lui font alors confiance sans réglage propre.
# Les navigateurs gèrent leur propre magasin : voir
# services.apps.browser.trustedCertificates (user/apps/browser/browser.nix), alimenté
# par la même liste dans modules.nix.
#
# Ne mets ici que des certificats PUBLICS de CA (.crt / .pem / .cer), jamais de clé privée.
{
  config,
  lib,
  pkgs,
  ...
}:
with lib;
let
  cfg = config.services.certificates;

  # security.pki.certificateFiles n'accepte que du PEM. Cette étape accepte aussi le DER
  # (.cer/.der) en le convertissant, et fait échouer le build si le fichier contient une
  # clé privée ou n'est pas un certificat lisible — filet de sécurité pour un dépôt public.
  toPem =
    file:
    pkgs.runCommand (strings.sanitizeDerivationName "ca-${baseNameOf file}.pem")
      { nativeBuildInputs = [ pkgs.openssl ]; }
      ''
        if grep -q -- 'PRIVATE KEY' ${file}; then
          echo "ERREUR : ${baseNameOf file} contient une clé privée, refusé." >&2
          exit 1
        fi
        if grep -q -- '-----BEGIN CERTIFICATE-----' ${file}; then
          cp ${file} "$out"
        else
          openssl x509 -inform DER -in ${file} -out "$out"
        fi
        openssl crl2pkcs7 -nocrl -certfile "$out" | openssl pkcs7 -print_certs -noout >/dev/null
      '';
in
{
  options.services.certificates = {
    enable = mkEnableOption "Enable extra trusted CA certificates on this machine.";

    files = mkOption {
      type = types.listOf types.path;
      default = [ ];
      example = literalExpression "[ ./certs/home-lan.crt ]";
      description = ''
        Fichiers de certificats (PEM ou DER) à ajouter au magasin de confiance du système.
        Ce doit être le certificat racine ou intermédiaire de la CA (pas celui d'un site).
        Avec les flakes, le fichier doit être suivi par git (`git add`).
      '';
    };

    pem = mkOption {
      type = types.listOf types.str;
      default = [ ];
      example = literalExpression ''
        [
          '''
            -----BEGIN CERTIFICATE-----
            ...
            -----END CERTIFICATE-----
          '''
        ]
      '';
      description = "Certificats PEM donnés directement en texte, en plus de `files`.";
    };
  };

  config = mkIf cfg.enable {
    security.pki.certificateFiles = map toPem cfg.files;
    security.pki.certificates = cfg.pem;
  };
}
