import 'package:dash_tools/l10n/l10n.dart';
import 'package:dash_tools/tools/jwt/jwt_controller.dart';

extension JwtL10n on AppLocalizations {
  String jwtFieldName(JwtKnownField field) => switch (field) {
    JwtKnownField.alg => jwtFieldAlg,
    JwtKnownField.typ => jwtFieldTyp,
    JwtKnownField.kid => jwtFieldKid,
    JwtKnownField.cty => jwtFieldCty,
    JwtKnownField.x5t => jwtFieldX5t,
    JwtKnownField.x5tS256 => jwtFieldX5tS256,
    JwtKnownField.scope => jwtFieldScope,
    JwtKnownField.azp => jwtFieldAzp,
    JwtKnownField.nonce => jwtFieldNonce,
    JwtKnownField.atHash => jwtFieldAtHash,
    JwtKnownField.cHash => jwtFieldCHash,
    JwtKnownField.fullName => jwtFieldFullName,
    JwtKnownField.email => jwtFieldEmail,
    JwtKnownField.roles => jwtFieldRoles,
  };

  String jwtFieldHint(JwtKnownField field) => switch (field) {
    JwtKnownField.alg => jwtFieldAlgHint,
    JwtKnownField.typ => jwtFieldTypHint,
    JwtKnownField.kid => jwtFieldKidHint,
    JwtKnownField.cty => jwtFieldCtyHint,
    JwtKnownField.x5t => jwtFieldX5tHint,
    JwtKnownField.x5tS256 => jwtFieldX5tS256Hint,
    JwtKnownField.scope => jwtFieldScopeHint,
    JwtKnownField.azp => jwtFieldAzpHint,
    JwtKnownField.nonce => jwtFieldNonceHint,
    JwtKnownField.atHash => jwtFieldAtHashHint,
    JwtKnownField.cHash => jwtFieldCHashHint,
    JwtKnownField.fullName => jwtFieldFullNameHint,
    JwtKnownField.email => jwtFieldEmailHint,
    JwtKnownField.roles => jwtFieldRolesHint,
  };

  String jwtClaimName(JwtRegisteredClaims claim) => switch (claim) {
    JwtRegisteredClaims.iss => jwtClaimIssName,
    JwtRegisteredClaims.sub => jwtClaimSubName,
    JwtRegisteredClaims.aud => jwtClaimAudName,
    JwtRegisteredClaims.exp => jwtClaimExpName,
    JwtRegisteredClaims.nbf => jwtClaimNbfName,
    JwtRegisteredClaims.iat => jwtClaimIatName,
    JwtRegisteredClaims.jti => jwtClaimJtiName,
  };

  String jwtAlgorithmHint(String alg) => switch (alg.toUpperCase()) {
    'HS256' => jwtAlgHmac('SHA-256'),
    'HS384' => jwtAlgHmac('SHA-384'),
    'HS512' => jwtAlgHmac('SHA-512'),
    'RS256' => jwtAlgRsa('SHA-256'),
    'RS384' => jwtAlgRsa('SHA-384'),
    'RS512' => jwtAlgRsa('SHA-512'),
    'ES256' => jwtAlgEcdsa('P-256', 'SHA-256'),
    'ES384' => jwtAlgEcdsa('P-384', 'SHA-384'),
    'ES512' => jwtAlgEcdsa('P-521', 'SHA-512'),
    'PS256' => jwtAlgPss('SHA-256'),
    'PS384' => jwtAlgPss('SHA-384'),
    'PS512' => jwtAlgPss('SHA-512'),
    'NONE' => jwtAlgNone,
    _ => jwtAlgOther(alg),
  };
}
