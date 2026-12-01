import SwiftUI
import WebKit

@main
struct HelmetHeroesApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .ignoresSafeArea()
                .statusBar(hidden: true)
        }
    }
}

struct ContentView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let controllerScript = """
        (function() {
            if (document.getElementById('hh-pad')) return;
            const s = document.createElement('style');
            s.textContent = `
                html, body { margin:0!important; padding:0!important; overflow:hidden!important; background:#000!important; }
                iframe { position:fixed!important; inset:0!important; width:100vw!important; height:100vh!important; border:none!important; }
                #hh-pad { position:fixed; inset:0; pointer-events:none; z-index:2147483647; user-select:none; -webkit-user-select:none; }
                .hb { position:absolute; background:rgba(255,255,255,.25); border:2px solid rgba(255,255,255,.6); color:#fff; font:700 12px sans-serif; border-radius:50%; display:flex; align-items:center; justify-content:center; pointer-events:auto; touch-action:none; }
                .hb:active { background:rgba(80,220,120,.75); transform:scale(.92); }
                #b-u{width:46px;height:46px;bottom:110px;left:70px} #b-d{width:46px;height:46px;bottom:20px;left:70px}
                #b-l{width:46px;height:46px;bottom:65px;left:22px} #b-r{width:46px;height:46px;bottom:65px;left:118px}
                #b-a{width:62px;height:62px;bottom:24px;right:24px;background:rgba(255,80,80,.45)}
                #b-j{width:52px;height:52px;bottom:98px;right:30px;background:rgba(80,180,255,.45)}
                #b-z{width:42px;height:42px;bottom:24px;right:98px} #b-x{width:42px;height:42px;bottom:78px;right:94px} #b-c{width:42px;height:42px;bottom:130px;right:84px}
                #b-b{width:38px;height:30px;top:12px;right:104px;border-radius:8px;font-size:10px}
                #b-m{width:38px;height:30px;top:12px;right:60px;border-radius:8px;font-size:10px}
                #b-e{width:38px;height:30px;top:12px;right:16px;border-radius:8px;font-size:10px}
            `;
            document.documentElement.appendChild(s);
            const p = document.createElement('div');
            p.id = 'hh-pad';
            p.innerHTML = '<div id="b-u" class="hb">▲</div><div id="b-d" class="hb">▼</div><div id="b-l" class="hb">◀</div><div id="b-r" class="hb">▶</div><div id="b-a" class="hb">ATK</div><div id="b-j" class="hb">JUMP</div><div id="b-z" class="hb">Z</div><div id="b-x" class="hb">X</div><div id="b-c" class="hb">C</div><div id="b-b" class="hb">BAG</div><div id="b-m" class="hb">MAP</div><div id="b-e" class="hb">USE</div>';
            document.documentElement.appendChild(p);

            const keys = {
                'b-u'🙁'ArrowUp',38],'b-d'🙁'ArrowDown',40],'b-l'🙁'ArrowLeft',37],'b-r'🙁'ArrowRight',39],
                'b-a'🙁' ',32],'b-j'🙁'ArrowUp',38],'b-z'🙁'z',90],'b-x'🙁'x',88],'b-c'🙁'c',67],
                'b-b'🙁'b',66],'b-m'🙁'm',77],'b-e'🙁'e',69]
            };
            function fire(type, k, c) {
                const canvas = document.querySelector('canvas');
                if (canvas) canvas.focus();
                const e = new KeyboardEvent(type, {key:k, keyCode:c, which:c, bubbles:true, cancelable:true});
                window.dispatchEvent(e); document.dispatchEvent(e);
                if (canvas) canvas.dispatchEvent(e);
            }
            Object.entries(keys).forEach(([id, [k, c]]) => {
                const el = document.getElementById(id);
                let t = null;
                el.addEventListener('touchstart', e => {
                    e.preventDefault();
                    if (!t) { fire('keydown', k, c); t = setInterval(() => fire('keydown', k, c), 50); }
                }, {passive:false});
                el.addEventListener('touchend', e => {
                    e.preventDefault(); clearInterval(t); t = null; fire('keyup', k, c);
                }, {passive:false});
            });
        })();
        """

        let userScript = WKUserScript(source: controllerScript, injectionTime: .atDocumentEnd, forMainFrameOnly: false)
        let contentController = WKUserContentController()
        contentController.addUserScript(userScript)

        let config = WKWebViewConfiguration()
        config.userContentController = contentController
        config.allowsInlineMediaPlayback = true

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.scrollView.isScrollEnabled = false
        webView.load(URLRequest(url: URL(string: "https://helmet-heroes.com")!))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
