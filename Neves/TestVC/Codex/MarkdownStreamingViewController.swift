private let readme = """
# MarkdownStreamingUIKitDemo

UIKit + WKWebView Markdown 流式渲染 Demo。

## 环境
- Xcode
- iOS 15+
- Swift
- 首次运行需要网络以加载 Marked、DOMPurify、Highlight.js CDN

## 接入
1. 新建 iOS App（UIKit / Swift）。
2. 将 `Sources/MarkdownStreamingViewController.swift` 加入工程。
3. 在 SceneDelegate 中设置根控制器：

```swift
window = UIWindow(windowScene: windowScene)
window?.rootViewController = UINavigationController(
    rootViewController: MarkdownStreamingViewController()
)
window?.makeKeyAndVisible()
```

## 接入真实流式接口
收到 SSE / WebSocket token 后调用：

```swift
markdownViewController.receiveToken(token)
```

建议将极小 token 按约 30–80ms 合并后更新 UI。

## 当前 Demo 的边界
当前每次更新都会重新解析完整 Markdown 并替换 DOM，适合学习和验证效果，不是生产级增量渲染。长回答建议升级为 Block 级增量解析，只更新当前未完成的 block。示例使用 DOMPurify 清理 HTML。生产环境建议将 JS/CSS 放入 App Bundle，避免依赖 CDN。
"""

import UIKit
import WebKit

class MarkdownStreamingViewController: TestBaseViewController {
    private let webView: WKWebView = {
        let config = WKWebViewConfiguration()
        let view = WKWebView(frame: .zero, configuration: config)
        view.isOpaque = false
        view.backgroundColor = .systemBackground
        view.scrollView.backgroundColor = .systemBackground
        return view
    }()

    private let startButton = UIButton(type: .system)
    private let clearButton = UIButton(type: .system)
    private let statusLabel = UILabel()

    private var streamTask: Task<Void, Never>?
    private var markdown = ""
    private var webReady = false
    private var pendingMarkdown: String?

    private let sample = """
    有。**Google 的 Gemini 也有对应的命令行工具和桌面开发工具**。

    ## 1. Google Antigravity

    ![示例图片](https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=1200)

    | 产品 | 作用 | 对应 OpenAI |
    |---|---|---|
    | **Antigravity App** | 桌面 Agent | Codex Desktop |
    | **Antigravity CLI** | 命令行 Agent | Codex CLI |
    | Antigravity IDE | AI 编程 IDE | AI 编程 IDE |

    主要能力：

    - 理解整个代码项目
    - 自动修改多个文件
    - 执行终端命令
    - 调试和修复代码

    > 流式输出时，图片加载不应该阻塞文字输出。

    ## 2. Swift 示例

    ```swift
    @MainActor
    func appendToken(_ token: String) {
        markdown += token
        render(markdown)
    }
    ```

    **建议：** 进一步实现 Block 级增量渲染。
    """

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Markdown Streaming"
        view.backgroundColor = .systemBackground
        setupUI()
        webView.navigationDelegate = self
        webView.loadHTMLString(Self.html, baseURL: nil)
    }

    deinit { streamTask?.cancel() }

    private func setupUI() {
        startButton.setTitle("开始模拟", for: .normal)
        startButton.titleLabel?.font = .boldSystemFont(ofSize: 16)
        startButton.addTarget(self, action: #selector(start), for: .touchUpInside)

        clearButton.setTitle("清空", for: .normal)
        clearButton.addTarget(self, action: #selector(clear), for: .touchUpInside)

        statusLabel.text = "等待开始"
        statusLabel.font = .systemFont(ofSize: 12)
        statusLabel.textColor = .secondaryLabel

        let bar = UIStackView(arrangedSubviews: [startButton, clearButton, UIView(), statusLabel])
        bar.axis = .horizontal
        bar.spacing = 12

        view.addSubview(bar)
        view.addSubview(webView)
        bar.translatesAutoresizingMaskIntoConstraints = false
        webView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            bar.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            bar.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            bar.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            bar.heightAnchor.constraint(equalToConstant: 40),
            webView.topAnchor.constraint(equalTo: bar.bottomAnchor, constant: 8),
            webView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            webView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            webView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }

    @objc private func start() {
        streamTask?.cancel()
        markdown = ""
        updateWeb("")
        statusLabel.text = "生成中…"
        startButton.isEnabled = false

        streamTask = Task { [weak self] in
            guard let self else { return }
            let chars = Array(sample)
            for offset in stride(from: 0, to: chars.count, by: 4) {
                print("begin~~")
                guard !Task.isCancelled else {
                    print("cancel~~")
                    return
                }
                let end = min(offset + 4, chars.count)
                markdown += String(chars[offset..<end])
                updateWeb(markdown)
                print("sleep~~")
                try? await Task.sleep(nanoseconds: 35_000_000)
                print("next~~")
            }
            statusLabel.text = "完成"
            startButton.isEnabled = true
            print("done~~")
        }
    }
    
    /**
     一个补充细节：在这个 UIKit 场景里，clear() 和这个 Task 闭包其实都在主线程串行执行。
     严格说，主线程不可能在“ updateWeb(markdown) 执行到一半”时插入 cancel() —— 实际时序是 Task 跑到下一句 sleep 挂起、让出主线程后，用户点“清空”，clear() 才在主线程执行 cancel()。
     但无论 cancel 发生在 sleep 期间还是 sleep 之前，最终都由 for 循环开头的 guard 兜住并结束任务，结果不变。
     */
    
    // 如果`streamTask`内部正在循环中，此时点击执行`clear`，那必定是`sleep`期间；
    // 执行了`cancel`，也必然是整个`clear`执行完，之后才会回到`sleep`结束，开启下一个循环；
    // 回到循环的开头，由于执行了`cancel`，这时候的`isCancelled`为`true`，因此`return`；
    // 所以直到这一步才是真正的结束整个`Task`的运行。
    /* 👉🏻 循环过程中点击清空，打印如下：
     begin~~
     sleep~~
     next~~
     begin~~
     sleep~~
     next~~
     begin~~
     sleep~~
     clear~~ 111
     clear~~ 222
     next~~
     begin~~
     cancel~~
     */

    @objc private func clear() {
        print("clear~~ 111")
        streamTask?.cancel()
        markdown = ""
        updateWeb("")
        statusLabel.text = "已清空"
        startButton.isEnabled = true
        print("clear~~ 222")
    }

    /// Connect your SSE/WebSocket layer here. Batch tiny tokens before calling.
    func receiveToken(_ token: String) {
        markdown += token
        updateWeb(markdown)
    }

    private func updateWeb(_ value: String) {
        guard webReady else {
            pendingMarkdown = value
            return
        }
        guard let data = try? JSONSerialization.data(withJSONObject: [value]),
              let json = String(data: data, encoding: .utf8),
              let left = json.firstIndex(of: "["),
              let right = json.lastIndex(of: "]") else { return }
        let argument = String(json[json.index(after: left)..<right])
        webView.evaluateJavaScript("window.setMarkdown(\(argument));")
    }

    private static let html = """
    <!doctype html><html><head>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta charset="utf-8">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/highlight.js@11.11.1/styles/github.min.css">
    <style>
    :root{color-scheme:light dark}
    body{margin:0;padding:14px 18px 36px;font:16px -apple-system,BlinkMacSystemFont,sans-serif;line-height:1.62;color:CanvasText;background:Canvas;overflow-wrap:anywhere}
    #answer{max-width:820px;margin:auto}
    h1,h2,h3{line-height:1.3;margin:1.35em 0 .55em}
    p{margin:.75em 0}a{color:#0a84ff}
    blockquote{margin:1em 0;padding:2px 0 2px 14px;border-left:3px solid #8e8e93;color:GrayText}
    table{border-collapse:collapse;width:100%;display:block;overflow-x:auto}
    th,td{border:1px solid #8e8e93;padding:7px 10px;text-align:left}
    pre{overflow-x:auto;padding:14px;border-radius:10px;background:color-mix(in srgb,CanvasText 7%,Canvas);font-size:13px}
    code{font-family:ui-monospace,SFMono-Regular,Menlo,monospace}
    :not(pre)>code{padding:2px 5px;border-radius:5px;background:color-mix(in srgb,CanvasText 8%,Canvas)}
    img{max-width:100%;height:auto;border-radius:12px}
    hr{border:0;border-top:1px solid #8e8e93;margin:1.5em 0}
    </style></head><body><main id="answer"></main>
    <script src="https://cdn.jsdelivr.net/npm/dompurify@3.2.6/dist/purify.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/marked@15.0.7/marked.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/highlight.js@11.11.1/lib/highlight.min.js"></script>
    <script>
    marked.setOptions({gfm:true,breaks:false});
    window.setMarkdown=function(md){
      const safe=DOMPurify.sanitize(marked.parse(md||''));
      const root=document.getElementById('answer');
      const nearBottom=window.innerHeight+window.scrollY>=document.documentElement.scrollHeight-100;
      root.innerHTML=safe;
      root.querySelectorAll('pre code').forEach(el=>hljs.highlightElement(el));
      root.querySelectorAll('img').forEach(img=>{
        img.loading='lazy';
        img.onerror=()=>{const p=document.createElement('p');p.textContent='图片加载失败';img.replaceWith(p)};
      });
      if(nearBottom)requestAnimationFrame(()=>window.scrollTo(0,document.documentElement.scrollHeight));
    };
    </script></body></html>
    """
}

extension MarkdownStreamingViewController: WKNavigationDelegate {
    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        webReady = true
        if let pendingMarkdown {
            self.pendingMarkdown = nil
            updateWeb(pendingMarkdown)
        }
    }
}
