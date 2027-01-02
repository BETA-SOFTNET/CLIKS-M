import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:bit_tool_module/bit_tool_module.dart';
import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:clicks_business_frontend/core/navigation/navigation_provider.dart';
import 'package:clicks_business_frontend/features/navigation/widgets/sidebar.dart';
import 'package:clicks_business_frontend/features/payments/document_vault/logic/document_expiry_calculator.dart';
import 'package:clicks_business_frontend/features/payments/document_vault/logic/document_file_handler.dart';
import 'package:clicks_business_frontend/features/payments/document_vault/logic/document_search_filter.dart';
import 'package:clicks_business_frontend/features/payments/document_vault/logic/document_vault_controller.dart';
import 'package:clicks_business_frontend/features/payments/document_vault/models/document_category.dart';
import 'package:clicks_business_frontend/features/payments/document_vault/models/document_file_reference.dart';
import 'package:clicks_business_frontend/features/payments/document_vault/models/document_filter.dart';
import 'package:clicks_business_frontend/features/payments/document_vault/presentation/pages/document_vault_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _SpyHttpOverrides extends HttpOverrides {
  int requestCount = 0;

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    requestCount += 1;
    return super.createHttpClient(context);
  }
}

/// Valid 1x1 transparent PNG bytes for testing real image rendering in preview/thumbnail.
final Uint8List _samplePngBytes = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+ip1sAAAAASUVORK5CYII=',
);

void main() {
  final fixedNow = DateTime(2026, 12, 3, 14, 30);

  group('Personal Financial Document Vault — Unit & Logic Tests', () {
    test(
      'Test Case 1 — Add a Bank Statement updates counts and search cleanly',
      () {
        final handler = DocumentFileHandler();
        final controller = DocumentVaultController(clock: () => fixedNow);
        addTearDown(controller.dispose);

        final picked = handler.validatePickedFile(
          PickedVaultFileInput(
            fileName: 'jan_statement.pdf',
            sizeBytes: 245000,
            bytes: Uint8List.fromList([1, 2, 3, 4]),
            mimeType: 'application/pdf',
          ),
        );
        expect(picked.isValid, isTrue);

        final added = controller.addDocuments([
          NewVaultDocumentDraft(
            title: 'January Bank Statement',
            categoryId: DocumentCategoryDefaults.bankStatementsId,
            institutionName: 'Sample Bank',
            documentDate: DateTime(2026, 1, 1),
            expiryDate: null,
            fileReference: picked.fileReference!,
          ),
        ]);

        expect(added, 1);
        final metrics = controller.state.summaryMetrics(now: fixedNow);
        final counts = controller.state.categoryCounts();

        expect(metrics.totalDocuments, 1);
        expect(metrics.activeCategories, 1);
        expect(metrics.expiringSoonCount, 0);
        expect(metrics.expiredCount, 0);
        expect(metrics.recentlyAddedCount, 1);
        expect(counts[DocumentCategoryDefaults.bankStatementsId], 1);

        final doc = controller.state.documents.single;
        expect(doc.fileKind, DocumentFileKind.pdf);
        expect(
          DocumentExpiryCalculator.evaluateStatus(
            doc.expiryDate,
            now: fixedNow,
          ),
          DocumentExpiryStatus.noExpiry,
        );

        controller.setSearchQuery('Sample Bank');
        expect(controller.state.filteredDocuments(now: fixedNow).length, 1);
      },
    );

    test(
      'Test Case 2 — Expiring Insurance Policy & boundary today handling',
      () {
        final handler = DocumentFileHandler();
        final controller = DocumentVaultController(clock: () => fixedNow);
        addTearDown(controller.dispose);

        final p1 = handler.validatePickedFile(
          PickedVaultFileInput(
            fileName: 'health_policy.pdf',
            sizeBytes: 120000,
            bytes: Uint8List.fromList([9, 8, 7]),
            mimeType: 'application/pdf',
          ),
        );
        final pToday = handler.validatePickedFile(
          PickedVaultFileInput(
            fileName: 'today_renewal.pdf',
            sizeBytes: 80000,
            bytes: Uint8List.fromList([5, 6]),
            mimeType: 'application/pdf',
          ),
        );
        final pActive = handler.validatePickedFile(
          PickedVaultFileInput(
            fileName: 'long_policy.pdf',
            sizeBytes: 80000,
            bytes: Uint8List.fromList([1, 2]),
            mimeType: 'application/pdf',
          ),
        );

        controller.addDocuments([
          NewVaultDocumentDraft(
            title: 'Health Insurance Policy',
            categoryId: DocumentCategoryDefaults.insuranceDocumentsId,
            documentDate: DateTime(2026, 1, 1),
            expiryDate: DateTime(2026, 12, 15),
            fileReference: p1.fileReference!,
          ),
          NewVaultDocumentDraft(
            title: 'Expiring Today Policy',
            categoryId: DocumentCategoryDefaults.insuranceDocumentsId,
            expiryDate: DateTime(2026, 12, 3, 0, 1),
            fileReference: pToday.fileReference!,
          ),
          NewVaultDocumentDraft(
            title: 'Future Term Policy',
            categoryId: DocumentCategoryDefaults.insuranceDocumentsId,
            expiryDate: DateTime(2027, 1, 10),
            fileReference: pActive.fileReference!,
          ),
        ]);

        final metrics = controller.state.summaryMetrics(now: fixedNow);
        expect(metrics.expiringSoonCount, 2);
        expect(metrics.expiredCount, 0);
        expect(
          DocumentExpiryCalculator.relativeExpiryText(
            DateTime(2026, 12, 3),
            now: fixedNow,
          ),
          'Expires today',
        );
        expect(
          DocumentExpiryCalculator.relativeExpiryText(
            DateTime(2026, 12, 15),
            now: fixedNow,
          ),
          'Expires in 12 days',
        );
      },
    );

    test(
      'Test Case 3 — Expired Document status, count, filter, and attention list',
      () {
        final handler = DocumentFileHandler();
        final controller = DocumentVaultController(clock: () => fixedNow);
        addTearDown(controller.dispose);

        final picked = handler.validatePickedFile(
          PickedVaultFileInput(
            fileName: 'expired_policy.pdf',
            sizeBytes: 50000,
            bytes: Uint8List.fromList([1]),
            mimeType: 'application/pdf',
          ),
        );

        controller.addDocuments([
          NewVaultDocumentDraft(
            title: 'Expired Policy',
            categoryId: DocumentCategoryDefaults.insuranceDocumentsId,
            expiryDate: DateTime(2026, 11, 21),
            fileReference: picked.fileReference!,
          ),
        ]);

        final doc = controller.state.documents.single;
        expect(
          DocumentExpiryCalculator.evaluateStatus(
            doc.expiryDate,
            now: fixedNow,
          ),
          DocumentExpiryStatus.expired,
        );
        expect(
          DocumentExpiryCalculator.relativeExpiryText(
            doc.expiryDate,
            now: fixedNow,
          ),
          'Expired 12 days ago',
        );

        expect(controller.state.summaryMetrics(now: fixedNow).expiredCount, 1);

        controller.setExpiryFilter(ExpiryFilterOption.expired);
        expect(controller.state.filteredDocuments(now: fixedNow).length, 1);

        final attention = DocumentExpiryCalculator.buildExpiryAttentionList(
          controller.state.documents,
          now: fixedNow,
        );
        expect(attention.map((d) => d.title), ['Expired Policy']);
      },
    );

    test(
      'Test Case 4 & 5 — Multi-field Search, Category Filter & Custom Category Guards',
      () {
        final handler = DocumentFileHandler();
        final controller = DocumentVaultController(clock: () => fixedNow);
        addTearDown(controller.dispose);

        final f1 = handler.validatePickedFile(
          PickedVaultFileInput(
            fileName: 'hdfc_q4.pdf',
            sizeBytes: 1000,
            bytes: Uint8List.fromList([1]),
          ),
        );
        final f2 = handler.validatePickedFile(
          PickedVaultFileInput(
            fileName: 'lic_cover.png',
            sizeBytes: 1000,
            bytes: _samplePngBytes,
          ),
        );

        controller.addDocuments([
          NewVaultDocumentDraft(
            title: 'Salary Statement',
            categoryId: DocumentCategoryDefaults.bankStatementsId,
            institutionName: 'HDFC Bank',
            tags: const ['salary', 'payroll'],
            fileReference: f1.fileReference!,
          ),
          NewVaultDocumentDraft(
            title: 'Term Cover',
            categoryId: DocumentCategoryDefaults.insuranceDocumentsId,
            institutionName: 'LIC India',
            tags: const ['life', 'renewal'],
            fileReference: f2.fileReference!,
          ),
        ]);

        // Search by institution
        controller.setSearchQuery('  hdfc ');
        expect(
          controller.state.filteredDocuments(now: fixedNow).map((d) => d.title),
          ['Salary Statement'],
        );

        // Search by tag
        controller.setSearchQuery('renewal');
        expect(
          controller.state.filteredDocuments(now: fixedNow).map((d) => d.title),
          ['Term Cover'],
        );

        // Search by category name
        controller.setSearchQuery('Bank Statements');
        expect(
          controller.state.filteredDocuments(now: fixedNow).map((d) => d.title),
          ['Salary Statement'],
        );

        // Clear search + select category
        controller.setSearchQuery('');
        controller.selectCategory(DocumentCategoryDefaults.bankStatementsId);
        expect(
          controller.state.filteredDocuments(now: fixedNow).map((d) => d.title),
          ['Salary Statement'],
        );

        // All Documents restores full list
        controller.selectCategory(null);
        expect(controller.state.filteredDocuments(now: fixedNow).length, 2);

        // Custom category cannot be deleted while non-empty without reassignment
        final custom = controller.addCustomCategory(
          name: 'Estate Wills',
          iconKey: 'briefcase',
        );
        expect(custom, isNotNull);
        final docId = controller.state.documents.first.id;
        controller.changeDocumentCategory(docId, custom!.id);
        expect(controller.deleteCustomCategory(custom.id), isFalse);
        expect(
          controller.deleteCustomCategory(
            custom.id,
            reassignToCategoryId: DocumentCategoryDefaults.otherDocumentsId,
          ),
          isTrue,
        );
        expect(
          controller.state.documents.first.categoryId,
          DocumentCategoryDefaults.otherDocumentsId,
        );
        // Default category cannot be deleted
        expect(
          controller.deleteCustomCategory(
            DocumentCategoryDefaults.bankStatementsId,
          ),
          isFalse,
        );
      },
    );

    test(
      'Test Case 6 & 7 — Edit Metadata preserves file ref; Delete removes only target',
      () {
        final handler = DocumentFileHandler();
        final controller = DocumentVaultController(clock: () => fixedNow);
        addTearDown(controller.dispose);

        final f1 = handler.validatePickedFile(
          PickedVaultFileInput(
            fileName: 'doc1.pdf',
            sizeBytes: 2048,
            bytes: Uint8List.fromList([1, 2, 3]),
          ),
        );
        final f2 = handler.validatePickedFile(
          PickedVaultFileInput(
            fileName: 'doc2.pdf',
            sizeBytes: 4096,
            bytes: Uint8List.fromList([4, 5, 6]),
          ),
        );

        controller.addDocuments([
          NewVaultDocumentDraft(
            title: 'First Statement',
            categoryId: DocumentCategoryDefaults.bankStatementsId,
            referenceNumber: 'ACC123456789',
            fileReference: f1.fileReference!,
          ),
          NewVaultDocumentDraft(
            title: 'Second Receipt',
            categoryId: DocumentCategoryDefaults.receiptsBillsId,
            fileReference: f2.fileReference!,
          ),
        ]);

        final doc1 = controller.state.documents.firstWhere(
          (d) => d.title == 'First Statement',
        );
        expect(doc1.maskedReferenceNumber, '****6789');

        // Edit category and expiry
        final ok = controller.updateDocumentMetadata(
          documentId: doc1.id,
          title: 'Tax Certificate Updated',
          categoryId: DocumentCategoryDefaults.taxDocumentsId,
          expiryDate: DateTime(2026, 12, 20),
        );
        expect(ok, isTrue);

        final counts = controller.state.categoryCounts();
        expect(counts[DocumentCategoryDefaults.bankStatementsId], 0);
        expect(counts[DocumentCategoryDefaults.taxDocumentsId], 1);
        expect(
          controller.state.summaryMetrics(now: fixedNow).expiringSoonCount,
          1,
        );
        final refId = doc1.fileReferenceId!;
        expect(controller.state.fileReferences[refId]?.hasBytes, isTrue);

        // Delete first doc only
        controller.deleteDocument(doc1.id);
        expect(controller.state.documents.length, 1);
        expect(controller.state.documents.single.title, 'Second Receipt');
        expect(controller.state.fileReferences.containsKey(refId), isFalse);
        expect(f1.fileReference!.hasBytes, isFalse);
      },
    );

    test(
      'Test Case 9 — Invalid file types, oversize (>25MB), 0-byte, MIME mismatch & cancel',
      () async {
        final handler = DocumentFileHandler(
          customPicker: ({required bool allowMultiple}) async => null,
        );

        final cancelledBatch = await handler.pickAndValidateFiles();
        expect(cancelledBatch.cancelled, isTrue);
        expect(cancelledBatch.pickerError, isNull);

        final unsupported = handler.validatePickedFile(
          const PickedVaultFileInput(fileName: 'malware.exe', sizeBytes: 1024),
        );
        expect(unsupported.isValid, isFalse);
        expect(unsupported.errorMessage, contains('unsupported file format'));

        final oversize = handler.validatePickedFile(
          const PickedVaultFileInput(
            fileName: 'huge_scan.pdf',
            sizeBytes: 26 * 1024 * 1024,
          ),
        );
        expect(oversize.isValid, isFalse);
        expect(oversize.errorMessage, contains('25 MB'));

        final emptyFile = handler.validatePickedFile(
          const PickedVaultFileInput(fileName: 'empty.pdf', sizeBytes: 0),
        );
        expect(emptyFile.isValid, isFalse);
        expect(emptyFile.errorMessage, contains('empty'));

        final mismatch = handler.validatePickedFile(
          const PickedVaultFileInput(
            fileName: 'spoofed.pdf',
            sizeBytes: 256,
            mimeType: 'text/html',
          ),
        );
        expect(mismatch.isValid, isFalse);
        expect(mismatch.errorMessage, contains('MIME type'));

        // Sorting helper verification
        final now = fixedNow;
        final sampleState = DocumentVaultController(clock: () => now)
          ..loadSampleDemoData();
        addTearDown(sampleState.dispose);
        final sortedAlpha = DocumentSearchFilter.apply(
          documents: sampleState.state.documents,
          categoriesById: sampleState.state.categoriesById,
          filter: const VaultFilterState(
            sortOption: DocumentSortOption.nameAsc,
          ),
          now: now,
        );
        expect(
          sortedAlpha.first.title.compareTo(sortedAlpha.last.title),
          lessThan(0),
        );
      },
    );
  });

  group('PersonalDocumentVaultPage — Widget, Navigation & Isolation Tests', () {
    testWidgets(
      'Upload PDF + reject invalid file, View Details mask/reveal, Preview, Grid/List, Delete & Lock/Unlock',
      (tester) async {
        final spy = _SpyHttpOverrides();
        final prev = HttpOverrides.current;
        HttpOverrides.global = spy;
        addTearDown(() => HttpOverrides.global = prev);

        tester.view.physicalSize = const Size(1440, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final handler = DocumentFileHandler(
          customPicker: ({required bool allowMultiple}) async => [
            PickedVaultFileInput(
              fileName: 'january_statement.pdf',
              sizeBytes: 2048,
              bytes: Uint8List.fromList([1, 2, 3, 4]),
              mimeType: 'application/pdf',
            ),
            const PickedVaultFileInput(
              fileName: 'too_large.pdf',
              sizeBytes: 26 * 1024 * 1024,
              mimeType: 'application/pdf',
            ),
          ],
        );

        await tester.pumpWidget(
          ProviderScope(
            child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: PersonalDocumentVaultPage(
                fileHandler: handler,
                referenceNow: fixedNow,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Empty state & required security preview banner visible
        expect(find.text('Personal Financial Document Vault'), findsOneWidget);
        expect(find.text('Your document vault is empty'), findsOneWidget);
        expect(
          find.textContaining(
            'UI Preview Mode: Documents are available temporarily',
          ),
          findsOneWidget,
        );

        // Open Upload Dialog
        await tester.tap(find.text('Upload Your First Document'));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Select File'));
        await tester.pumpAndSettle();

        // Invalid oversize error displayed while valid file is queued
        expect(find.textContaining('exceeds the 25 MB'), findsOneWidget);
        expect(find.textContaining('january_statement.pdf'), findsOneWidget);

        // Enter institution + reference number + confirm upload
        await tester.enterText(
          find.widgetWithText(
            TextField,
            'Institution / Organization Name (Optional)',
          ),
          'HDFC Bank',
        );
        await tester.enterText(
          find.widgetWithText(
            TextField,
            'Document Reference Number (Optional)',
          ),
          'ACCT99881234',
        );
        await tester.tap(find.text('Review Summary'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Add to Vault'));
        await tester.pumpAndSettle();

        expect(
          find.text("Document added to this session's vault."),
          findsOneWidget,
        );
        expect(find.text('January Statement'), findsOneWidget);

        // View Details shows masked reference number and allows temporary reveal
        await tester.tap(find.byTooltip('More Options').first);
        await tester.pumpAndSettle();
        await tester.tap(find.text('View Details'));
        await tester.pumpAndSettle();
        expect(find.text('****1234'), findsOneWidget);
        await tester.tap(find.text('Reveal'));
        await tester.pumpAndSettle();
        expect(find.text('ACCT99881234'), findsOneWidget);

        // Open Preview -> honest PDF prototype message (no fake PDF renderer)
        await tester.tap(find.text('Preview'));
        await tester.pumpAndSettle();
        expect(
          find.text('PDF Preview Not Available in Prototype'),
          findsOneWidget,
        );
        await tester.tap(find.text('Close'));
        await tester.pumpAndSettle();

        // Switch to List View & verify single table row without duplicates
        await tester.tap(find.text('List View'));
        await tester.pumpAndSettle();
        expect(find.byType(DataTable), findsOneWidget);
        expect(find.text('January Statement'), findsOneWidget);

        // Test Lock & Unlock Vault (Test Case 10)
        await tester.tap(find.text('Lock Vault').first);
        await tester.pumpAndSettle();
        expect(
          find.text('Your Personal Document Vault is Locked'),
          findsOneWidget,
        );
        expect(find.textContaining('Security preview only.'), findsOneWidget);

        await tester.tap(find.text('Unlock Vault').first);
        await tester.pumpAndSettle();
        expect(find.text('January Statement'), findsOneWidget);

        // Delete with confirmation (Cancel keeps it, Delete removes it)
        await tester.ensureVisible(find.byTooltip('Actions').first);
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Actions').first);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Delete'));
        await tester.pumpAndSettle();
        expect(find.text('Delete Document?'), findsOneWidget);
        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();
        expect(find.text('January Statement'), findsOneWidget);

        await tester.ensureVisible(find.byTooltip('Actions').first);
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Actions').first);
        await tester.pumpAndSettle();
        await tester.tap(find.text('Delete'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Delete').last);
        await tester.pumpAndSettle();
        expect(find.text('Your document vault is empty'), findsOneWidget);

        expect(spy.requestCount, 0);
      },
    );

    testWidgets(
      'Payments Desktop Sidebar & Mobile Drawer navigate to consolidated AppRoute.financialTools',
      (tester) async {
        tester.view.physicalSize = const Size(1280, 800);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final mockClient = MockClient((_) async {
          return http.Response(jsonEncode({'success': true, 'data': []}), 200);
        });
        ApiClient.setHttpClient(mockClient);
        addTearDown(() => ApiClient.setHttpClient(null));

        final desktopContainer = ProviderContainer(
          overrides: [
            bitToolApiModuleProvider.overrideWithValue(
              BitToolApiModule(customHttpClient: mockClient),
            ),
          ],
        );
        addTearDown(desktopContainer.dispose);
        desktopContainer
            .read(navigationProvider.notifier)
            .setRoute(AppRoute.transaction);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: desktopContainer,
            child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(platform: TargetPlatform.macOS),
              home: const Scaffold(
                body: Row(
                  children: [
                    Sidebar(),
                    Expanded(child: SizedBox()),
                  ],
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Personal Document Vault'), findsNothing);
        expect(find.text('Planner'), findsOneWidget);
        await tester.tap(find.text('Planner'));
        await tester.pumpAndSettle();

        expect(
          desktopContainer.read(navigationProvider).currentRoute,
          AppRoute.planner,
        );
        expect(
          desktopContainer.read(navigationProvider).currentModule,
          AppModule.payments,
        );

        // Mobile Drawer
        tester.view.physicalSize = const Size(390, 844);
        final mobileContainer = ProviderContainer(
          overrides: [
            bitToolApiModuleProvider.overrideWithValue(
              BitToolApiModule(customHttpClient: mockClient),
            ),
          ],
        );
        addTearDown(mobileContainer.dispose);
        mobileContainer
            .read(navigationProvider.notifier)
            .setRoute(AppRoute.transaction);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: mobileContainer,
            child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: ThemeData(platform: TargetPlatform.android),
              home: const Scaffold(body: Sidebar()),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Personal Document Vault'), findsNothing);
        expect(find.text('Planner'), findsOneWidget);
        await tester.tap(find.text('Planner'));
        await tester.pumpAndSettle();

        expect(
          mobileContainer.read(navigationProvider).currentRoute,
          AppRoute.planner,
        );
        expect(
          mobileContainer.read(navigationProvider).currentModule,
          AppModule.payments,
        );

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(milliseconds: 1));
        desktopContainer.dispose();
        mobileContainer.dispose();
        await tester.pump(const Duration(milliseconds: 1));
      },
    );

    for (final size in const [
      Size(320, 640),
      Size(390, 844),
      Size(768, 1024),
      Size(1440, 900),
    ]) {
      testWidgets(
        'Test Case 11 — Renders without overflow with populated docs & expiry tab at ${size.width.toInt()}x${size.height.toInt()}',
        (tester) async {
          tester.view.physicalSize = size;
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          await tester.pumpWidget(
            ProviderScope(
              child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: PersonalDocumentVaultPage(referenceNow: fixedNow),
              ),
            ),
          );
          await tester.pumpAndSettle();

          // Load sample demo data so Grid cards, badges & counts render across viewports
          await tester.ensureVisible(find.text('Load Sample Demo Items'));
          await tester.tap(find.text('Load Sample Demo Items'));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);

          // Check Expiry & Document Reminders tab without overflow
          await tester.ensureVisible(
            find.textContaining('Expiry & Document Reminders'),
          );
          await tester.tap(find.textContaining('Expiry & Document Reminders'));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        },
      );
    }
  });
}