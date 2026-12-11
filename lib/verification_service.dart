import 'package:face_recognition_sdk/face_recognition_sdk.dart';

/// On-device check for the "secure-door-access-control" flow: activates the engine, enrolls a
/// reference person in the local gallery, and identifies a probe photo with liveness on.
class VerificationService {
  VerificationService({required this.useCase});

  final String useCase;

  // Keep the license key out of source control.
  static const _license = 'YOUR_LICENSE_KEY';

  Future<String> activate() async {
    final state = await FaceEngine.instance.start(_license);
    return state == EngineState.ready
        ? 'Ready'
        : 'Activation failed: ${FaceEngine.instance.stateMessage}';
  }

  Future<String> enrollReference(String photoPath) async {
    final gallery = await FaceGallery.open();
    final outcome = await gallery.enroll('Reference', useCase, photoPath);
    if (outcome is EnrollRejected) return 'Enroll failed: ${outcome.reason}';
    return 'Reference saved.';
  }

  Future<String> check(String probePath) async {
    final gallery = await FaceGallery.open();
    final outcome = await gallery.identify(probePath, FaceLimits.standard, livenessOn: true);
    if (outcome is IdentifyRejected) return 'Rejected: ${outcome.reason}';
    if (outcome is IdentifyDone) {
      final best = outcome.result.primary?.best;
      if (best == null) return 'No match.';
      return '${best.name} (${best.similarity.toStringAsFixed(2)})';
    }
    return 'Unexpected result.';
  }
}
