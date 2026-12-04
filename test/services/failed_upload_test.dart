import 'package:fieldlog_mobile/services/media_upload_queue_service.dart';
import 'package:flutter_test/flutter_test.dart';

FailedUpload _failed(String lastError) => FailedUpload(
  attachmentId: 'a',
  submissionId: 's',
  originalName: 'clip.mp4',
  sessionName: 'UAT',
  lastError: lastError,
);

void main() {
  test('server rejections of the file itself are not retried', () {
    for (final error in [
      'Content type not allowed.',
      'Uploaded file is empty.',
      'File too large (max 10 MB).',
      'Invalid file size.',
      'Local media file is missing.',
    ]) {
      expect(_failed(error).canRetry, isFalse, reason: error);
    }
  });

  test('other failures can be retried', () {
    expect(_failed('Upload state changed concurrently; please retry.').canRetry, isTrue);
    expect(_failed('Attachment not found.').canRetry, isTrue);
    expect(_failed('').canRetry, isTrue);
  });
}
