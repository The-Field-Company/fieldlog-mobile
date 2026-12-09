import 'dart:async';
import 'package:flutter/material.dart';
import 'package:fieldlog_mobile/app_typography.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import '../theme/app_colors.dart';
import '../models/session.dart';
import '../services/app_version_service.dart';
import '../services/auth_service.dart';
import '../services/draft_service.dart';
import '../services/media_upload_queue_service.dart';
import '../services/preferences_service.dart';
import '../services/powersync_service.dart';
import '../services/connectivity_service.dart';
import '../widgets/sync_status_widget.dart';

class EntryScreen extends StatefulWidget {
  const EntryScreen({super.key});

  @override
  State<EntryScreen> createState() => _EntryScreenState();
}

class _EntryScreenState extends State<EntryScreen> {
  String? _username;
  FormDraft? _draft;
  List<Session> _subscriptions = [];
  bool _isOnline = true;

  StreamSubscription<List<Map<String, dynamic>>>? _sessionSubscription;
  StreamSubscription<bool>? _connectivitySubscription;

  @override
  void initState() {
    super.initState();
    _loadUsername();
    _loadDraft();
    DraftService.changes.addListener(_loadDraft);
    _isOnline = ConnectivityService.isOnline;
    _connectivitySubscription = ConnectivityService.stream.listen((online) {
      if (mounted) setState(() => _isOnline = online);
    });
    _listenToSessions();
  }

  Future<void> _loadUsername() async {
    final username = await AuthService.getUsernameAsync();
    if (mounted) setState(() => _username = username);
  }

  Future<void> _loadDraft() async {
    final draft = await DraftService.latest();
    if (mounted) setState(() => _draft = draft);
  }


  void _listenToSessions() {
    final db = PowerSyncService.getPowerSync();
    if (db == null) return;
    _sessionSubscription = db
        .watch(
          'SELECT * FROM fieldlog_session'
          ' UNION'
          ' SELECT * FROM local_sessions'
          '   WHERE id NOT IN (SELECT id FROM fieldlog_session)'
          ' ORDER BY name ASC',
        )
        .listen((rows) {
          if (!mounted) return;
          setState(() {
            _subscriptions = rows.map((row) => Session.fromRow(row)).toList();
          });
        });
  }

  Future<bool> _confirmLogoutWithUnsynced() async {
    final count = await PowerSyncService.countUnsyncedRecords();
    final summary = MediaUploadQueueService.currentSummary;
    final files =
        summary.hasActivity ? summary.pendingTotal + summary.failedCount : 0;
    if (count == 0 && files == 0) return true;
    if (!mounted) return false;
    final unknown = count == null;
    final parts = [
      if (unknown)
        'Records'
      else if (count > 0)
        count == 1 ? '1 record' : '$count records',
      if (files > 0) files == 1 ? '1 media file' : '$files media files',
    ];
    final items = parts.join(' and ');
    final single = !unknown && count + files == 1;
    final status = unknown
        ? 'may not have'
        : single
            ? 'has not'
            : 'have not';
    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: AppColors.primaryBg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(32, 24, 32, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.cloud_off_outlined,
                size: 32,
                color: Colors.orange.shade700,
              ),
              const SizedBox(height: 16),
              Text(
                count != 0 ? 'Records not uploaded yet' : 'Media not uploaded yet',
                textAlign: TextAlign.center,
                style: AppTypography.textStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$items on this device $status '
                'been uploaded. Logging out now will delete '
                '${single ? 'it' : 'them'}. Stay signed in to keep '
                '${single ? 'it' : 'them'} on this device.',
                textAlign: TextAlign.center,
                style: AppTypography.textStyle(
                  fontSize: 15,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Stay signed in'),
              ),
              const SizedBox(height: 4),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.error,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(
                  single ? 'Log out and delete it' : 'Log out and delete them',
                  style: AppTypography.textStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.error,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    return confirmed ?? false;
  }

  Future<void> _logout() async {
    if (!await _confirmLogoutWithUnsynced()) return;
    try {
      await PowerSyncService.disconnectPowerSync();
    } catch (e, stackTrace) {
      await Sentry.captureException(e, stackTrace: stackTrace);
    }
    await DraftService.clearAll();
    await AuthService.logout();
    await PreferencesService.clearCachedSession();
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
  }

  @override
  void dispose() {
    DraftService.changes.removeListener(_loadDraft);
    _sessionSubscription?.cancel();
    _connectivitySubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                children: [
                  if (_username != null)
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Text(
                        _username!,
                        style: AppTypography.textStyle(
                          fontSize: 12,
                          color: AppColors.textTertiary,
                        ),
                      ),
                    ),
                  const Spacer(),
                  const SyncStatusWidget(),
                  if (_isOnline)
                    IconButton(
                      icon: const Icon(
                        Icons.explore_outlined,
                        color: AppColors.accent,
                      ),
                      onPressed: () => Navigator.pushNamed(context, '/browse'),
                      tooltip: 'Browse sessions',
                    ),
                  IconButton(
                    icon: const Icon(
                      Icons.logout_outlined,
                      color: AppColors.textTertiary,
                    ),
                    onPressed: _logout,
                    tooltip: 'Sign out',
                  ),
                ],
              ),
            ),
            const UploadProgressBar(),

            // Scrollable content
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                children: [
                  const SizedBox(height: 24),

                  // Logo
                  Center(child: Image.asset('assets/logo.png', height: 100)),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      'Scientific Field Data Collection',
                      style: AppTypography.textStyle(
                        fontSize: 14,
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  ValueListenableBuilder<bool>(
                    valueListenable: AppVersionService.updateAvailable,
                    builder: (context, available, _) {
                      if (!available) return const SizedBox.shrink();
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: InkWell(
                          onTap: AppVersionService.openUpdatePage,
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppColors.borderColor),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.system_update_outlined,
                                  size: 20,
                                  color: AppColors.accent,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Update available',
                                        style: AppTypography.textStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.textPrimary,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'A new version of FieldLog is ready.',
                                        style: AppTypography.textStyle(
                                          fontSize: 13,
                                          color: AppColors.textSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Update',
                                  style: AppTypography.textStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.accent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  if (_draft != null) ...[
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pushNamed(
                          context,
                          '/form',
                          arguments: _draft!.session,
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.accent,
                          side: const BorderSide(color: AppColors.accent),
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.play_arrow_rounded, size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Continue draft: ${_draft!.session.name}',
                                    style: AppTypography.textStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    _draft!.filledCount == 1
                                        ? '1 field filled'
                                        : '${_draft!.filledCount} fields filled',
                                    style: AppTypography.textStyle(
                                      fontSize: 12,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Section header
                  Text(
                    'Sessions',
                    style: AppTypography.textStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Sessions list or empty state
                  if (_subscriptions.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 32),
                      child: Column(
                        children: [
                          Icon(
                            Icons.inbox_outlined,
                            size: 40,
                            color: AppColors.textTertiary,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No sessions yet.',
                            style: AppTypography.textStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _isOnline
                                ? 'Tap Browse to find and join a session.'
                                : 'Go online to browse and join sessions.',
                            style: AppTypography.textStyle(
                              fontSize: 13,
                              color: AppColors.textTertiary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    )
                  else
                    ..._subscriptions.map(
                      (session) => _SessionCard(
                        session: session,
                        onTap: () async {
                          final nav = Navigator.of(context);
                          await PreferencesService.cacheSession(session);
                          if (!mounted) return;
                          nav.pushNamed('/form', arguments: session);
                        },
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  final Session session;
  final VoidCallback onTap;

  const _SessionCard({required this.session, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.borderColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      session.name,
                      style: AppTypography.textStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    if (session.description.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        session.description,
                        style: AppTypography.textStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.textTertiary),
            ],
          ),
        ),
      ),
    );
  }
}
