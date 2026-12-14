// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get settings => 'Pengaturan';

  @override
  String get languageAndCountry => 'Bahasa dan negara';

  @override
  String get countrySetsLanguage =>
      'Negara menentukan bahasa aplikasi sesuai bahasa ibu yang dipakai sebagian besar orang di sana. Anda bisa memilih bahasa lain di bawah.';

  @override
  String get appLanguage => 'Bahasa';

  @override
  String get country => 'Negara';

  @override
  String get chooseOrSearchCountry => 'Pilih atau cari negara';

  @override
  String get chooseCountryForGuides =>
      'Pilih negara untuk menampilkan panduan yang sesuai untuk Anda.';

  @override
  String deviceSuggestion(String countryName) {
    return 'Saran dari perangkat: $countryName. Pilih untuk mengonfirmasi.';
  }

  @override
  String get skip => 'Lewati';

  @override
  String get next => 'Berikutnya';

  @override
  String get visitGroup => 'Kunjungi grup';

  @override
  String get onboardingCommunityMessage =>
      'Anda tidak sendirian — ada grup orang tua yang juga mengalami hal ini.';

  @override
  String get onboardingSupportTitle => 'Dukungan di\nRumah';

  @override
  String get onboardingSupportBody =>
      'Untuk orang tua yang ingin membimbing anaknya setiap hari, meski tempat terapi jauh atau mahal.';

  @override
  String get onboardingSupportOffline => 'Semuanya berjalan tanpa internet';

  @override
  String get onboardingSupportExplains =>
      'Setiap bagian menjelaskan apa yang perlu dilakukan';

  @override
  String get onboardingSupportObserve =>
      'Alat untuk mengamati, bukan untuk mendiagnosis';

  @override
  String get onboardingRoutineTitle => 'Jadwal dan\nPerasaan';

  @override
  String get onboardingRoutineBody =>
      'Tunjukkan kepada anak Anda apa yang akan terjadi berikutnya, dan catat bagaimana perasaannya hari ini.';

  @override
  String get onboardingRoutineVisualSchedule =>
      'Jadwal bergambar untuk rutinitas harian';

  @override
  String get onboardingRoutineCustom => 'Tambahkan rutinitas Anda sendiri';

  @override
  String get onboardingRoutineFeelings => '16 perasaan, cukup satu ketukan';

  @override
  String get onboardingSensoryTitle => 'Sensorik dan\nPerilaku';

  @override
  String get onboardingSensoryBody =>
      'Cari tahu apa yang memicu meltdown, dan kegiatan apa yang membantu anak Anda.';

  @override
  String get onboardingSensoryProfile => 'Profil sensorik untuk 5 indra';

  @override
  String get onboardingSensoryActivities =>
      'Kegiatan di rumah dengan pengatur waktu';

  @override
  String get onboardingSensoryIncidents => 'Catatan kejadian dengan model ABC';

  @override
  String get onboardingMilestonesTitle => 'Tahapan\ndan Bintang';

  @override
  String get onboardingMilestonesBody =>
      'Pantau tumbuh kembang anak Anda, dan jadikan setiap keberhasilan hadiah sungguhan.';

  @override
  String get onboardingMilestonesAreas => 'Tahapan perkembangan di 4 bidang';

  @override
  String get onboardingMilestonesStars =>
      'Satu bintang untuk setiap kegiatan yang selesai';

  @override
  String get onboardingMilestonesRewards => 'Anda yang menentukan hadiahnya';

  @override
  String get onboardingReportsTitle => 'Laporan dan\nPrivasi';

  @override
  String get onboardingReportsBody =>
      'Satu PDF untuk dibawa saat konsultasi — dan data yang tidak pernah keluar dari ponsel Anda.';

  @override
  String get onboardingReportsComplete =>
      'Laporan lengkap untuk Dokter Spesialis Anak Tumbuh Kembang';

  @override
  String get onboardingReportsOffline => 'Tanpa akun dan tanpa internet';

  @override
  String get onboardingReportsProtection => 'Dilindungi PIN atau sidik jari';

  @override
  String get disclaimerTitle => 'Catatan Kesehatan yang Penting';

  @override
  String get disclaimerHeadline => 'Ini bukan pengganti diagnosis.';

  @override
  String get disclaimerBody =>
      'Aplikasi AuDHD adalah panduan untuk dukungan di rumah dan BUKAN pengganti diagnosis resmi dari Dokter Spesialis Anak Tumbuh Kembang. Seorang anak bisa menunjukkan tanda-tanda seperti ini tanpa memiliki kondisi tersebut — atau tanpa memiliki kondisi apa pun. Silakan berkonsultasi dengan tenaga ahli untuk pemeriksaan yang tepat.';

  @override
  String get disclaimerScope =>
      'Ini untuk setiap orang tua yang membesarkan anak berkebutuhan khusus — autisme, ADHD, keterlambatan bicara, atau yang belum ada jawabannya.';

  @override
  String get disclaimerAcknowledge => 'Saya Mengerti';

  @override
  String get homeTourStarsTitle => 'Bintang Kiko';

  @override
  String get homeTourStarsBody =>
      'Bintang ini bertambah setiap ada kegiatan yang selesai dan tahapan perkembangan yang tercapai. Ketuk untuk melihat hadiah yang sudah Anda tentukan untuk anak Anda.';

  @override
  String get homeTourQuickLinksTitle => 'Tiga tombol cepat';

  @override
  String get homeTourQuickLinksBody =>
      'Baru menampilkan apa yang ditambahkan ke aplikasi. Grup membuka Facebook para orang tua. Beri Nilai membuka Play Store.';

  @override
  String get homeTourSectionsTitle => 'Lima bagian utama';

  @override
  String get homeTourSectionsBody =>
      'Beranda untuk ringkasan, Jadwal untuk hari anak Anda, Bermain untuk kegiatan di rumah, Tahapan untuk tumbuh kembang, dan Profil untuk data anak dan PIN.';

  @override
  String get homeMoreTools => 'Alat lainnya';

  @override
  String welcomeBackNamed(String childName) {
    return 'Kita di sini lagi untuk $childName.';
  }

  @override
  String get welcomeBack => 'Kita di sini lagi untuk Anda.';

  @override
  String get homeParentTipLabel => 'Untuk Anda hari ini';

  @override
  String get homeLogMood => 'Catat suasana hati hari ini';

  @override
  String get homeTabHome => 'Beranda';

  @override
  String get homeTabSchedule => 'Jadwal';

  @override
  String get homeTabPlay => 'Bermain';

  @override
  String get homeTabMilestones => 'Tahapan';

  @override
  String get homeTabProfile => 'Profil';
}
