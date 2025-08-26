import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../../consts/consts.dart';
import '../../controllers/camera_controller.dart';
import '../../services/api_services.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeState();
}

enum MenuOptions { id_1, id_2 }

class _HomeState extends State<HomeScreen> {
  late InAppWebViewController _webViewController;
  String currentUrl = "";
  double progress = 0;
  bool hasInternet = true;
  final controller = Get.put(CameraController());

  @override
  void initState() {
    super.initState();
    initConnectivity();
    Connectivity().onConnectivityChanged.listen((
      List<ConnectivityResult> results,
    ) {
      final isConnected =
          results.isNotEmpty &&
          results.any((result) => result != ConnectivityResult.none);
      setState(() => hasInternet = isConnected);
      if (isConnected && currentUrl.isNotEmpty) {
        _webViewController.reload();
      }
    });
  }

  Future<void> initConnectivity() async {
    try {
      final result = await Connectivity().checkConnectivity();
      final isConnected =
          result.isNotEmpty && result.any((r) => r != ConnectivityResult.none);
      setState(() => hasInternet = isConnected);
    } catch (e) {
      debugPrint("Connectivity check error: $e");
      setState(() => hasInternet = false);
    }
  }

  Future<void> downloadFile(String url) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final savePath =
          "${tempDir.path}/${DateTime.now().microsecondsSinceEpoch}.png";
      await Dio().download(url, savePath);
      debugPrint("✅ File đã lưu tại: $savePath");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Đã tải xuống thành công!')),
        );
      }
    } catch (error) {
      debugPrint("❌ Lỗi tải file: $error");
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Tải xuống thất bại: $error')));
      }
    }
  }

  Future<void> _toPage(String id) async {
    if (!hasInternet) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Không có kết nối internet')),
        );
      }
      return;
    }
    await _webViewController.loadUrl(
      urlRequest: URLRequest(
        url: WebUri(
          "${ApiServices().urlDashboard}?token=${controller.token}&id_tre_em=$id",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final urlDashboard =
        "${ApiServices().urlDashboard}?token=${controller.token}&id_tre_em=${controller.id_1}";
    debugPrint("🌐 Dashboard URL: $urlDashboard");

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: progress < 1.0
            ? Row(
                children: [
                  dangtai.text.color(purpleColor).make(),
                  const SizedBox(width: 20),
                  const SpinKitThreeBounce(
                    color: Colors.greenAccent,
                    size: 30.0,
                  ),
                ],
              )
            : tenungdung.text.color(purpleColor).make(),
        actions: [
          IconButton(
            icon: const Icon(Icons.replay),
            onPressed: () {
              if (hasInternet) {
                _webViewController.reload();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Không có kết nối internet')),
                );
              }
            },
          ),
          PopupMenuButton<MenuOptions>(
            key: const ValueKey('ShowPopupMenu'),
            onSelected: (value) {
              switch (value) {
                case MenuOptions.id_1:
                  _toPage(controller.id_1.toString());
                  break;
                case MenuOptions.id_2:
                  _toPage(controller.id_2.toString());
                  break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: MenuOptions.id_1,
                child: Text(controller.tendaydu_1.toString()),
              ),
              PopupMenuItem(
                value: MenuOptions.id_2,
                child: Text(controller.tendaydu_2.toString()),
              ),
            ],
          ),
        ],
      ),
      body: hasInternet
          ? Column(
              children: [
                if (progress < 1.0) LinearProgressIndicator(value: progress),
                Expanded(
                  child: InAppWebView(
                    initialUrlRequest: URLRequest(url: WebUri(urlDashboard)),
                    initialOptions: InAppWebViewGroupOptions(
                      crossPlatform: InAppWebViewOptions(
                        useOnDownloadStart: true,
                      ),
                    ),
                    onWebViewCreated: (controller) {
                      _webViewController = controller;
                    },
                    onLoadStart: (controller, url) {
                      setState(() => currentUrl = url?.toString() ?? "");
                    },
                    onLoadStop: (controller, url) {
                      setState(() => currentUrl = url?.toString() ?? "");
                    },
                    onProgressChanged: (controller, progress) {
                      setState(() => this.progress = progress / 100);
                    },
                    onDownloadStartRequest:
                        (controller, DownloadStartRequest request) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Đang tải xuống...')),
                          );
                          downloadFile(request.url.toString());
                        },
                  ),
                ),
              ],
            )
          : Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.signal_wifi_off,
                    size: 80,
                    color: Colors.redAccent,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Không có Internet.\nVui lòng kiểm tra kết nối.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: initConnectivity,
                    child: const Text('Thử lại'),
                  ),
                ],
              ),
            ),
    );
  }
}
