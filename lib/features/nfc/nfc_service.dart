import 'package:flutter/services.dart';
import 'package:nfc_manager/nfc_manager.dart';
import 'package:metro_ticketing/features/nfc/models/nfc_result.dart';

class NfcService {
  Future<NfcResult> readTag() async {
    try {
      final isAvailable = await NfcManager.instance.isAvailable();
      if (!isAvailable) {
        return NfcResult.failure('NFC غير مفعل على الجهاز');
      }

      NfcResult? result;
      await NfcManager.instance.startSession(
        onDiscovered: (NfcTag tag) async {
          try {
            final ndef = Ndef.from(tag);

            if (ndef == null) {
              result = NfcResult.failure('نوع البطاقة غير مدعوم');
              return;
            }

            final message = await ndef.read();

            if (message.records.isEmpty) {
              result = NfcResult.failure('لا توجد بيانات في البطاقة');
              return;
            }

            final record = message.records.first;
            final payload = String.fromCharCodes(record.payload);

            result = NfcResult.success(
              'تم قراءة البطاقة بنجاح',
              {
                'id': _bytesToHex(tag.data['identifier'] as List<int>),
                'payload': payload,
                'type': record.type.toString(),
              },
            );
          } catch (e) {
            result =
                NfcResult.failure('خطأ في معالجة البيانات: ${e.toString()}');
          } finally {
            await NfcManager.instance.stopSession();
          }
        },
        onError: (error) async {
          result = NfcResult.failure('خطأ في جلسة NFC: ${error.message}');
          await NfcManager.instance.stopSession();
        },
        pollingOptions: {
          NfcPollingOption.iso14443,
          NfcPollingOption.iso15693,
        },
      );

      return result ?? NfcResult.failure('حدث خطأ غير متوقع أثناء بدء الجلسة');
    } on PlatformException catch (e) {
      return NfcResult.failure('خطأ في نظام التشغيل: ${e.message}');
    } catch (e) {
      return NfcResult.failure('خطأ غير متوقع: ${e.toString()}');
    }
  }

  Future<NfcResult> writeTag(String data) async {
    try {
      final isAvailable = await NfcManager.instance.isAvailable();
      if (!isAvailable) {
        return NfcResult.failure('NFC غير مفعل على الجهاز');
      }

      NfcResult? result;
      await NfcManager.instance.startSession(
        onDiscovered: (NfcTag tag) async {
          try {
            final ndef = Ndef.from(tag);

            if (ndef == null || !ndef.isWritable) {
              result = NfcResult.failure('البطاقة غير قابلة للكتابة');
              return;
            }

            final message = NdefMessage([
              NdefRecord.createText(data),
            ]);

            await ndef.write(message);

            result = NfcResult.success('تمت الكتابة بنجاح');
          } catch (e) {
            result = NfcResult.failure('خطأ في الكتابة: ${e.toString()}');
          } finally {
            await NfcManager.instance.stopSession();
          }
        },
        onError: (error) async {
          result = NfcResult.failure('خطأ في جلسة NFC: ${error.message}');
          await NfcManager.instance.stopSession();
        },
        pollingOptions: {
          NfcPollingOption.iso14443,
          NfcPollingOption.iso15693,
        },
      );

      return result ??
          NfcResult.failure('حدث خطأ غير متوقع أثناء بدء جلسة الكتابة');
    } catch (e) {
      return NfcResult.failure('خطأ غير متوقع: ${e.toString()}');
    }
  }

  String _bytesToHex(List<int> bytes) {
    return bytes
        .map((byte) => byte.toRadixString(16).padLeft(2, '0'))
        .join(':');
  }
}
