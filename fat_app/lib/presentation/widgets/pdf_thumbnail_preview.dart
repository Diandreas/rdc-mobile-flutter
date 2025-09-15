import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:io' as io show Platform;
import 'package:pdfx/pdfx.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:http/http.dart' as http;

class PdfThumbnailPreview extends StatefulWidget {
  final String pdfUrl;
  final double width;
  final double height;
  final BorderRadius? borderRadius;
  final BoxFit fit;
  final VoidCallback? onTap;
  final Widget? placeholder;
  final Widget? errorWidget;

  const PdfThumbnailPreview({
    super.key,
    required this.pdfUrl,
    this.width = 120,
    this.height = 160,
    this.borderRadius,
    this.fit = BoxFit.cover,
    this.onTap,
    this.placeholder,
    this.errorWidget,
  });

  @override
  State<PdfThumbnailPreview> createState() => _PdfThumbnailPreviewState();
}

class _PdfThumbnailPreviewState extends State<PdfThumbnailPreview> {
  late final Future<Uint8List?> _pdfDataFuture;
  final _cacheManager = DefaultCacheManager();

  @override
  void initState() {
    super.initState();
    _pdfDataFuture = _loadPdfData();
  }

  bool get _isPdfRenderSupported {
    if (kIsWeb) return true; // pdf_render a une implémentation Web
    // Éviter MissingPluginException sur les plateformes non supportées
    try {
      return io.Platform.isAndroid || io.Platform.isIOS || io.Platform.isMacOS || io.Platform.isWindows;
    } catch (_) {
      return false;
    }
  }

  // Helper sécurisé pour lire des propriétés de plateforme dans les logs
  T? _safe<T>(T Function() fn) {
    try {
      return fn();
    } catch (_) {
      return null;
    }
  }

  // Rend la première page du PDF et renvoie les octets PNG/JPEG (adapté à pdfx)
  Future<Uint8List?> _renderFirstPage(Uint8List pdfData, int width, int height) async {
    if (pdfData.isEmpty) return null;

    if (!_isPdfRenderSupported) {
      debugPrint('pdf_render non supporté sur cette plateforme. Aperçu désactivé.');
      return null;
    }

    PdfDocument? doc;
    PdfPage? page;
    PdfPageImage? pageImage;
    try {
      final totalSw = Stopwatch()..start();
      debugPrint('Ouverture du document PDF en mémoire... (taille data=${pdfData.length})');
      doc = await PdfDocument.openData(pdfData);
      debugPrint('Document ouvert. Chargement de la page 1...');
      page = await doc.getPage(1);
      // Calcule une taille de rendu cohérente
      double pageRatio = 1.0;
      if (page.height != 0) {
        pageRatio = page.width / page.height;
      }
      if (!pageRatio.isFinite || pageRatio <= 0) {
        debugPrint('Ratio de page invalide (${pageRatio}), fallback à 0.707 (A4 portrait)');
        pageRatio = 0.707; // approx A4 portrait ratio
      }
      // Si les tailles fournies sont invalides (0), utiliser une base raisonnable
      int targetHeight = height;
      int targetWidth = width;
      if (targetWidth <= 0 && targetHeight <= 0) {
        targetHeight = 512; // base raisonnable
        targetWidth = (targetHeight * pageRatio).toInt();
        debugPrint('Tailles invalide (0). Utilisation base 512 -> ${targetWidth}x${targetHeight}');
      } else {
        if (targetWidth <= 0) {
          targetWidth = (targetHeight * pageRatio).toInt();
          debugPrint('Width<=0, calculé via ratio: width=${targetWidth}');
        }
        if (targetHeight <= 0) {
          targetHeight = (targetWidth / pageRatio).toInt();
          debugPrint('Height<=0, calculé via ratio: height=${targetHeight}');
        }
      }
      debugPrint('Page 1 chargée. Rendu en ${targetWidth}x${targetHeight} (ratio ${pageRatio.toStringAsFixed(3)})...');
      final renderSw = Stopwatch()..start();
      // pdfx: appel de rendu basique (width/height attendent des doubles)
      pageImage = await page.render(
        width: targetWidth.toDouble(),
        height: targetHeight.toDouble(),
      );
      renderSw.stop();
      debugPrint('Temps de rendu page: ${renderSw.elapsedMilliseconds}ms');
      final imageSw = Stopwatch()..start();
      if (pageImage == null) {
        imageSw.stop();
        totalSw.stop();
        debugPrint('Rendu de page nul: pageImage == null');
        return null;
      }
      final bytes = pageImage.bytes;
      imageSw.stop();
      debugPrint('Rendu terminé. Octets image: ${bytes.length}');
      totalSw.stop();
      debugPrint('Durée totale rendu (open+page+render+image): ${totalSw.elapsedMilliseconds}ms');
      return bytes;
    } catch (e, st) {
      debugPrint('ERREUR lors du rendu de la première page: $e');
      debugPrint('Stack trace: $st');
      return null;
    } finally {
      try { await page?.close(); } catch (_) {}
      try { await doc?.close(); } catch (_) {}
    }
  }

  Future<Uint8List?> _loadPdfData() async {
    try {
      debugPrint('=== DÉBUT DU CHARGEMENT DU PDF ===');
      debugPrint('URL du PDF: ${widget.pdfUrl}');
      
      // Vérifier si l'URL est valide
      if (widget.pdfUrl.isEmpty) {
        debugPrint('ERREUR: URL du PDF vide');
        return null;
      }

      // Vérifier si l'URL est bien formée
      final uri = Uri.tryParse(widget.pdfUrl);
      if (uri == null || !uri.isAbsolute) {
        debugPrint('ERREUR: URL du PDF mal formée: ${widget.pdfUrl}');
        return null;
      }
      debugPrint('URL analysée avec succès: $uri');

      // Essayer de récupérer depuis le cache local sans déclencher de téléchargement
      try {
        debugPrint('Recherche du PDF dans le cache (sans téléchargement)...');
        final cached = await _cacheManager.getFileFromCache(widget.pdfUrl);
        if (cached != null) {
          final file = cached.file;
          if (await file.exists()) {
            debugPrint('PDF trouvé dans le cache: ${file.path}');
            debugPrint('Taille du fichier en cache: ${await file.length()} octets');
            final bytes = await file.readAsBytes();
            if (bytes.isNotEmpty) {
              debugPrint('Lecture du cache réussie: ${bytes.length} octets');
              return bytes;
            } else {
              debugPrint('AVERTISSEMENT: Le fichier en cache est vide');
            }
          }
        } else {
          debugPrint('PDF non présent dans le cache. Téléchargement requis.');
        }
      } catch (e, stackTrace) {
        debugPrint('ERREUR lors de l\'accès au cache: $e');
        debugPrint('Stack trace: $stackTrace');
      }

      // Télécharger le fichier PDF
      debugPrint('Tentative de téléchargement du PDF depuis: ${widget.pdfUrl}');
      try {
        final stopwatch = Stopwatch()..start();
        final response = await http
            .get(
              Uri.parse(widget.pdfUrl),
              headers: {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Safari/537.36',
                'Accept': 'application/pdf',
                'Accept-Language': 'fr-FR,fr;q=0.9,en-US;q=0.8,en;q=0.7',
                // Certains hébergeurs exigent un Referer "navigateur"
                'Referer': 'https://www.google.com/',
                'Connection': 'keep-alive',
              },
            )
            .timeout(const Duration(seconds: 90));
        stopwatch.stop();
        
        debugPrint('Réponse du serveur reçue en ${stopwatch.elapsedMilliseconds}ms');
        debugPrint('Code de statut: ${response.statusCode}');
        debugPrint('Taille de la réponse: ${response.contentLength} octets');
        debugPrint('En-têtes de la réponse: ${response.headers}');

        if (response.statusCode == 200) {
          final bytes = response.bodyBytes;
          debugPrint('Téléchargement réussi, taille des données: ${bytes.length} octets');
          
          // Vérifier si les données semblent être un PDF valide
          if (bytes.length >= 4) {
            final signature = String.fromCharCodes(bytes.sublist(0, 4));
            debugPrint('Signature des premiers octets: $signature');
            if (signature != '%PDF') {
              debugPrint('AVERTISSEMENT: Le fichier téléchargé ne semble pas être un PDF valide');
            }
          }
          
          // Sauvegarder dans le cache
          try {
            debugPrint('Sauvegarde dans le cache...');
            await _cacheManager.putFile(
              widget.pdfUrl,
              bytes,
              fileExtension: 'pdf',
            );
            debugPrint('Sauvegarde dans le cache réussie');
          } catch (e) {
            debugPrint('ERREUR lors de la sauvegarde dans le cache: $e');
          }
          
          return bytes;
        } else {
          debugPrint('ERREUR: Échec du téléchargement avec le code ${response.statusCode}');
          debugPrint('Corps de la réponse: ${response.body}');
          // Essayer via cache manager en secours
          try {
            debugPrint('Tentative de secours via cache manager (downloadFile)...');
            final sw = Stopwatch()..start();
            final info = await _cacheManager.downloadFile(
              widget.pdfUrl,
              authHeaders: const {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Safari/537.36',
                'Accept': 'application/pdf',
                'Accept-Language': 'fr-FR,fr;q=0.9,en-US;q=0.8,en;q=0.7',
                'Referer': 'https://www.google.com/',
                'Connection': 'keep-alive',
              },
            );
            final f = info.file;
            final bytes = await f.readAsBytes();
            sw.stop();
            debugPrint('downloadFile terminé en ${sw.elapsedMilliseconds}ms');
            if (bytes.isNotEmpty) {
              debugPrint('Téléchargement via cache manager réussi: ${bytes.length} octets');
              return bytes;
            }
          } catch (e) {
            debugPrint('Échec du secours via cache manager: $e');
          }
          return null;
        }
      } catch (e, stackTrace) {
        debugPrint('ERREUR lors du téléchargement: $e');
        debugPrint('Stack trace: $stackTrace');
        // Essayer via cache manager en secours si timeout/erreur
        try {
          debugPrint('Tentative de secours via cache manager (downloadFile) après erreur...');
          final sw = Stopwatch()..start();
          final info = await _cacheManager.downloadFile(
            widget.pdfUrl,
            authHeaders: const {
              'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Safari/537.36',
              'Accept': 'application/pdf',
              'Accept-Language': 'fr-FR,fr;q=0.9,en-US;q=0.8,en;q=0.7',
              'Referer': 'https://www.google.com/',
              'Connection': 'keep-alive',
            },
          );
          final f = info.file;
          final bytes = await f.readAsBytes();
          sw.stop();
          debugPrint('downloadFile (fallback) terminé en ${sw.elapsedMilliseconds}ms');
          if (bytes.isNotEmpty) {
            debugPrint('Téléchargement via cache manager réussi: ${bytes.length} octets');
            return bytes;
          }
        } catch (e2) {
          debugPrint('Échec du secours via cache manager après erreur: $e2');
        }
        return null;
      }
    } catch (e, stackTrace) {
      debugPrint('ERREUR CRITIQUE dans _loadPdfData: $e');
      debugPrint('Stack trace: $stackTrace');
      return null;
    } finally {
      debugPrint('=== FIN DU CHARGEMENT DU PDF ===\n');
    }
  }

  Widget _buildPlaceholder() {
    debugPrint('Affichage du placeholder par défaut');
    return widget.placeholder ??
        Container(
          color: Colors.grey[200],
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.picture_as_pdf, size: 32, color: Colors.grey[400]),
              const SizedBox(height: 4),
              Text(
                'Aperçu PDF',
                style: TextStyle(fontSize: 10, color: Colors.grey[600]),
              ),
            ],
          ),
        );
  }

  Widget _buildErrorWidget(String message) {
    debugPrint('Affichage de l\'icône PDF (aperçu indisponible). Raison: $message');
    return Container(
      color: Colors.grey[100],
      alignment: Alignment.center,
      child: Icon(
        Icons.picture_as_pdf,
        size: 36,
        color: Colors.red[400],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('\n=== DÉBUT DU RENDU PDF THUMBNAIL ===');
    debugPrint('URL du PDF: ${widget.pdfUrl}');
    debugPrint('Dimensions: ${widget.width}x${widget.height}');
    debugPrint('Plateforme: kIsWeb=${kIsWeb}, android=${_safe(() => io.Platform.isAndroid)}, ios=${_safe(() => io.Platform.isIOS)}, macos=${_safe(() => io.Platform.isMacOS)}, windows=${_safe(() => io.Platform.isWindows)}, linux=${_safe(() => io.Platform.isLinux)}');
    debugPrint('pdf_render supporté: ${_isPdfRenderSupported}');
    
    return GestureDetector(
      onTap: () {
        debugPrint('Clic sur la miniature du PDF: ${widget.pdfUrl}');
        if (widget.onTap != null) {
          widget.onTap!();
        }
      },
      child: ClipRRect(
        borderRadius: widget.borderRadius ?? BorderRadius.circular(8),
        child: Container(
          width: widget.width,
          height: widget.height,
          color: Colors.grey[100],
          child: !_isPdfRenderSupported
              ? _buildErrorWidget('Aperçu non supporté sur cette plateforme')
              : FutureBuilder<Uint8List?>(
            future: _pdfDataFuture,
            builder: (context, snapshot) {
              debugPrint('\n--- État du FutureBuilder ---');
              debugPrint('Connection state: ${snapshot.connectionState}');
              debugPrint('Has data: ${snapshot.hasData}');
              debugPrint('Has error: ${snapshot.hasError}');
              debugPrint('Contraintes du layout: width=${widget.width}, height=${widget.height}');
              if (!widget.width.isFinite) {
                debugPrint('Largeur infinie détectée: la taille de rendu sera déduite du ratio de la page.');
              }
              
              if (snapshot.hasError) {
                debugPrint('ERREUR dans le FutureBuilder:');
                debugPrint('  - Erreur: ${snapshot.error}');
                debugPrint('  - Stack trace: ${snapshot.stackTrace}');
              }
              
              // État: En cours de chargement
              if (snapshot.connectionState == ConnectionState.waiting) {
                debugPrint('STATUS: Chargement en cours...');
                final placeholder = widget.placeholder ??
                    const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 8),
                          Text('Chargement du PDF...', style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    );
                debugPrint('Affichage du placeholder de chargement');
                return placeholder;
              } 
              
              // État: Erreur ou données manquantes
              else if (snapshot.hasError || !snapshot.hasData) {
                debugPrint('STATUS: Erreur ou données manquantes');
                debugPrint('  - Erreur: ${snapshot.error}');
                debugPrint('  - Données disponibles: ${snapshot.data != null}');
                
                final errorWidget = widget.errorWidget ??
                    Container(
                      color: Colors.grey[200],
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.error_outline, size: 36, color: Colors.red[400]),
                          const SizedBox(height: 8),
                          Text(
                            'Erreur de chargement',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 12, color: Colors.red, fontWeight: FontWeight.bold),
                          ),
                          if (snapshot.error != null) ...[
                            const SizedBox(height: 4),
                            Text(
                              '${snapshot.error}'.split('\n').first,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 10, color: Colors.red),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ],
                      ),
                    );
                
                debugPrint('Affichage du widget d\'erreur');
                return errorWidget;
              } 
              
              // État: Données disponibles
              else {
                final data = snapshot.data!;
                debugPrint('STATUS: Données PDF reçues avec succès');
                debugPrint('  - Taille des données: ${data.length} octets');
                debugPrint('  - Début des données: ${data.take(4).map((b) => b.toRadixString(16).padLeft(2, '0')).join(' ')}');
                
                try {
                  debugPrint('Tentative de rendu du PDF (rendu direct)...');
                  final renderWidth = widget.width.isFinite ? (widget.width * 2).toInt() : 0;
                  final renderHeight = widget.height.isFinite ? (widget.height * 2).toInt() : 0;
                  return FutureBuilder<Uint8List?>(
                    future: _renderFirstPage(data, renderWidth, renderHeight),
                    builder: (context, imgSnap) {
                      if (imgSnap.connectionState == ConnectionState.waiting) {
                        return Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              CircularProgressIndicator(),
                              SizedBox(height: 8),
                              Text('Rendu de la page...'),
                            ],
                          ),
                        );
                      }
                      if (imgSnap.hasError || !imgSnap.hasData) {
                        return _buildErrorWidget('Aperçu non disponible');
                      }
                      return Image.memory(
                        imgSnap.data!,
                        width: widget.width.isFinite ? widget.width : null,
                        height: widget.height.isFinite ? widget.height : null,
                        fit: widget.fit,
                      );
                    },
                  );
                } catch (e, stackTrace) {
                  debugPrint('ERREUR lors du rendu du PDF:');
                  debugPrint('  - Type: ${e.runtimeType}');
                  debugPrint('  - Message: $e');
                  debugPrint('  - Stack trace: $stackTrace');
                  
                  return _buildErrorWidget('Erreur critique: ${e.toString().split('\n').first}');
                }
              }
            },
          ),
        ),
      ),
    );
  }
}
