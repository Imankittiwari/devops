$html_template_top = @"
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DevOps 4D Holographic OS</title>
    
    <!-- Libraries -->
    <script src="https://cdn.jsdelivr.net/npm/marked/marked.min.js"></script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/prism/1.29.0/themes/prism-tomorrow.min.css" rel="stylesheet" />
    <script src="https://cdnjs.cloudflare.com/ajax/libs/prism/1.29.0/prism.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/prism/1.29.0/components/prism-bash.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/prism/1.29.0/components/prism-yaml.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/prism/1.29.0/components/prism-json.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/prism/1.29.0/components/prism-python.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/prism/1.29.0/components/prism-docker.min.js"></script>
    
    <!-- 3D/4D Live Graphics Libraries -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/three.js/r134/three.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/vanta@latest/dist/vanta.net.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/vanilla-tilt/1.8.0/vanilla-tilt.min.js"></script>
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        @import url('https://fonts.googleapis.com/css2?family=Orbitron:wght@400;700;900&family=Share+Tech+Mono&display=swap');

        :root {
            --primary-glow: #00ffff;
            --secondary-glow: #ff00ff;
            --alert-glow: #ff3300;
            --hud-bg: rgba(5, 10, 20, 0.8); /* Slightly darker for visibility without Vanta */
            --border-color: rgba(0, 255, 255, 0.3);
        }

        body, html {
            margin: 0; padding: 0;
            height: 100vh; overflow: hidden;
            background-color: #010308; /* Fallback background */
            background-image: radial-gradient(circle at center, #051024 0%, #000000 100%);
            color: #e0f7fa;
            font-family: 'Share Tech Mono', monospace;
        }

        /* The 3D Canvas Background */
        #vanta-bg {
            position: fixed;
            top: 0; left: 0;
            width: 100%; height: 100%;
            z-index: -2;
        }

        /* 4D HUD Overlay effect */
        .hud-overlay {
            position: fixed;
            top: 0; left: 0; right: 0; bottom: 0;
            background: linear-gradient(rgba(0,255,255,0.03) 1px, transparent 1px),
                        linear-gradient(90deg, rgba(0,255,255,0.03) 1px, transparent 1px);
            background-size: 30px 30px;
            pointer-events: none;
            z-index: -1;
            box-shadow: inset 0 0 100px rgba(0,255,255,0.2);
        }

        #app-container {
            display: flex;
            width: 100%; height: 100%;
            position: relative;
        }

        /* Live Metrics Sidebar (Left) */
        #hud-sidebar {
            width: 360px;
            background: var(--hud-bg);
            border-right: 1px solid var(--border-color);
            display: flex; flex-direction: column;
            z-index: 100;
            box-shadow: 10px 0 30px rgba(0,255,255,0.1);
            backdrop-filter: blur(10px);
        }

        #hud-header {
            padding: 25px 20px;
            text-align: center;
            border-bottom: 1px solid var(--border-color);
            background: rgba(0,255,255,0.05);
            position: relative;
            overflow: hidden;
        }
        
        #hud-header::before {
            content: ''; position: absolute; top: -50%; left: -50%; width: 200%; height: 200%;
            background: conic-gradient(transparent, rgba(0,255,255,0.3), transparent 30%);
            animation: spin 4s linear infinite;
        }

        @keyframes spin { 100% { transform: rotate(360deg); } }

        #hud-header h1 {
            font-family: 'Orbitron', sans-serif;
            font-weight: 900;
            font-size: 1.8rem;
            color: #fff;
            margin: 0;
            text-shadow: 0 0 10px var(--primary-glow), 0 0 20px var(--primary-glow);
            position: relative; z-index: 1;
        }

        /* Unique Feature: Live Holographic Planet/Radar */
        #radar-container {
            width: 110px; height: 110px;
            margin: 15px auto;
            border-radius: 50%;
            border: 2px solid var(--border-color);
            position: relative;
            background: radial-gradient(circle, rgba(0,255,255,0.1) 0%, transparent 70%);
            box-shadow: 0 0 30px rgba(0,255,255,0.4), inset 0 0 20px rgba(0,255,255,0.3);
            z-index: 1;
            overflow: hidden;
        }
        .radar-sweep {
            position: absolute; top: 0; left: 0; width: 50%; height: 50%;
            background: linear-gradient(45deg, transparent, rgba(0,255,255,0.8));
            transform-origin: bottom right;
            animation: radar 2s linear infinite;
        }
        @keyframes radar { 100% { transform: rotate(360deg); } }

        #nav-links {
            list-style: none; padding: 15px; margin: 0;
            flex-grow: 1; overflow-y: auto;
        }

        #nav-links li {
            padding: 14px 15px; margin-bottom: 12px;
            cursor: pointer;
            background: rgba(0,0,0,0.6);
            border: 1px solid rgba(0,255,255,0.2);
            border-radius: 8px;
            font-size: 1.05rem; color: #a5f3fc;
            display: flex; align-items: center;
            transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
            position: relative;
            overflow: hidden;
            text-transform: uppercase;
            font-family: 'Orbitron', sans-serif;
            letter-spacing: 1px;
        }

        #nav-links li::after {
            content: ''; position: absolute; left: -100%; top: 0; width: 100%; height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }

        #nav-links li:hover {
            transform: scale(1.03);
            border-color: var(--primary-glow);
            box-shadow: 0 0 15px var(--primary-glow);
            color: #fff;
            background: rgba(0,255,255,0.1);
        }
        #nav-links li:hover::after { left: 100%; }

        #nav-links li.active {
            background: rgba(0, 255, 255, 0.2);
            border-color: var(--primary-glow);
            color: #fff;
            box-shadow: inset 0 0 20px rgba(0,255,255,0.4), 0 0 15px rgba(0,255,255,0.5);
            font-weight: bold;
        }
        #nav-links li i { margin-right: 15px; font-size: 1.3rem; color: var(--primary-glow); }

        /* Main Content Area */
        #main-wrapper {
            flex-grow: 1;
            display: flex; flex-direction: column;
            overflow: hidden;
            position: relative;
        }

        #mobile-header {
            display: none; padding: 15px 20px;
            background: var(--hud-bg); border-bottom: 1px solid var(--border-color);
            align-items: center; justify-content: space-between; backdrop-filter: blur(10px);
        }

        #content-scroll {
            flex-grow: 1; overflow-y: auto; padding: 40px; scroll-behavior: smooth;
            perspective: 2000px;
        }

        #content {
            max-width: 1100px; margin: 0 auto;
            padding-bottom: 150px;
        }

        /* 3D Glassmorphism Sections */
        .tilt-card {
            background: rgba(5, 10, 25, 0.85); /* Darkened to ensure readability even without Vanta */
            border: 1px solid rgba(0, 255, 255, 0.4);
            border-radius: 15px;
            padding: 45px;
            margin-bottom: 60px;
            box-shadow: 0 30px 60px rgba(0,0,0,0.9), inset 0 0 0 1px rgba(255,255,255,0.05);
            backdrop-filter: blur(10px);
            position: relative;
        }

        .tilt-card::before {
            content: ''; position: absolute; top: 0; left: 0; width: 100%; height: 4px;
            background: linear-gradient(90deg, var(--primary-glow), var(--secondary-glow), var(--primary-glow));
            background-size: 200% 100%;
            animation: gradient-shift 3s ease infinite;
            box-shadow: 0 0 15px var(--primary-glow);
        }

        @keyframes gradient-shift { 0% { background-position: 0% 50%; } 50% { background-position: 100% 50%; } 100% { background-position: 0% 50%; } }

        .tilt-card h1, .tilt-card h2, .tilt-card h3 {
            font-family: 'Orbitron', sans-serif;
            color: #fff;
            text-shadow: 0 0 15px var(--primary-glow), 0 0 5px var(--primary-glow);
            margin-top: 1.5em; border-bottom: 1px solid rgba(0,255,255,0.2); padding-bottom: 10px;
        }
        
        .tilt-card h1 { font-size: 3.5rem; text-align: center; text-transform: uppercase; background: -webkit-linear-gradient(#fff, #00ffff); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .tilt-card p, .tilt-card li { font-size: 1.2rem; line-height: 1.8; color: #a5f3fc; text-shadow: 0 0 3px rgba(0,0,0,0.9); }
        .tilt-card pre {
            background: rgba(0,0,0,0.9) !important;
            border: 1px solid var(--border-color);
            border-left: 5px solid var(--secondary-glow);
            box-shadow: 0 15px 35px rgba(0,0,0,0.8), 0 0 20px rgba(255,0,255,0.2);
            border-radius: 8px; padding: 25px;
            overflow-x: auto;
        }

        .tilt-card code { font-family: 'Fira Code', 'Consolas', monospace; color: #ff00ff; text-shadow: 0 0 5px rgba(255,0,255,0.5); }
        .tilt-card a { color: var(--primary-glow); text-shadow: 0 0 8px var(--primary-glow); text-decoration: none; border-bottom: 1px dotted var(--primary-glow); }
        .tilt-card table { width: 100%; border-collapse: collapse; margin: 2em 0; background: rgba(0,0,0,0.4); border-radius: 8px; border: 1px solid var(--border-color); }
        .tilt-card th { background: rgba(0,255,255,0.15); padding: 15px; color: var(--primary-glow); }
        .tilt-card td { border: 1px solid rgba(0,255,255,0.1); padding: 12px; }

        /* AI Assistant */
        #ai-widget { position: fixed; bottom: 40px; right: 40px; z-index: 9999; }
        #ai-toggle {
            width: 85px; height: 85px; border-radius: 50%;
            background: rgba(0,0,0,0.8);
            border: 2px solid var(--primary-glow);
            color: var(--primary-glow); font-size: 2.5rem;
            cursor: pointer;
            box-shadow: 0 0 40px var(--primary-glow), inset 0 0 30px var(--primary-glow);
            display: flex; align-items: center; justify-content: center;
            backdrop-filter: blur(10px);
            animation: pulse-glow 2s infinite alternate;
            position: relative;
        }

        #ai-toggle::before {
            content: ''; position: absolute; top: -10px; left: -10px; right: -10px; bottom: -10px;
            border-radius: 50%;
            border: 2px dashed var(--secondary-glow);
            animation: spin-reverse 8s linear infinite;
        }

        @keyframes spin-reverse { 100% { transform: rotate(-360deg); } }
        @keyframes pulse-glow { 0% { box-shadow: 0 0 20px var(--primary-glow); transform: scale(1); } 100% { box-shadow: 0 0 50px var(--primary-glow), 0 0 80px #fff; transform: scale(1.1); } }

        #ai-chat-box {
            position: absolute; bottom: 110px; right: 0;
            width: 420px; height: 600px;
            background: rgba(5,10,20,0.95);
            border: 2px solid var(--primary-glow);
            border-radius: 15px;
            box-shadow: 0 0 60px rgba(0,255,255,0.4), inset 0 0 20px rgba(0,255,255,0.2);
            backdrop-filter: blur(25px);
            display: none; flex-direction: column;
            transform-origin: bottom right;
            animation: hologram-pop 0.5s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            overflow: hidden;
        }

        #ai-chat-box::after {
            content: ''; position: absolute; top: 0; left: 0; right: 0; bottom: 0;
            background: repeating-linear-gradient(0deg, transparent, transparent 2px, rgba(0,255,255,0.03) 2px, rgba(0,255,255,0.03) 4px);
            pointer-events: none;
        }

        @keyframes hologram-pop { 0% { opacity: 0; transform: scale(0.1) translateY(200px); filter: hue-rotate(180deg); } 100% { opacity: 1; transform: scale(1) translateY(0); filter: hue-rotate(0deg); } }

        #ai-chat-header {
            padding: 20px;
            border-bottom: 2px solid var(--primary-glow);
            background: linear-gradient(90deg, rgba(0,255,255,0.2), transparent);
            display: flex; justify-content: space-between; align-items: center;
            z-index: 2;
        }
        #ai-chat-header h3 { margin: 0; font-family: 'Orbitron', sans-serif; color: #fff; text-shadow: 0 0 10px var(--primary-glow); font-size: 1.4rem; }
        #ai-messages {
            flex-grow: 1; padding: 20px; overflow-y: auto; display: flex; flex-direction: column; gap: 20px; z-index: 2;
        }
        .chat-msg { padding: 15px 20px; border-radius: 12px; font-size: 1.05rem; max-width: 85%; line-height: 1.5; }
        .msg-ai { background: rgba(0,255,255,0.1); border: 1px solid var(--primary-glow); color: #fff; align-self: flex-start; border-top-left-radius: 0; box-shadow: 0 0 15px rgba(0,255,255,0.2); }
        .msg-user { background: rgba(255,0,255,0.1); border: 1px solid var(--secondary-glow); color: #fff; align-self: flex-end; border-top-right-radius: 0; box-shadow: 0 0 15px rgba(255,0,255,0.2); }
        #ai-input-area { padding: 15px; border-top: 1px solid var(--border-color); display: flex; background: rgba(0,0,0,0.8); z-index: 2; }
        #ai-input { flex-grow: 1; background: rgba(0,255,255,0.05); border: 1px solid var(--primary-glow); color: #fff; padding: 15px; border-radius: 8px; font-family: 'Share Tech Mono', monospace; font-size: 1.1rem; outline: none; }
        #ai-send { background: var(--primary-glow); border: none; padding: 0 25px; margin-left: 10px; border-radius: 8px; font-size: 1.5rem; cursor: pointer; color: #000; box-shadow: 0 0 20px var(--primary-glow); }

        ::-webkit-scrollbar { width: 10px; }
        ::-webkit-scrollbar-track { background: rgba(0,0,0,0.8); }
        ::-webkit-scrollbar-thumb { background: var(--primary-glow); border-radius: 5px; }
    </style>
</head>
<body>

<div id="vanta-bg"></div>
<div class="hud-overlay"></div>

<div id="app-container">
    <div id="hud-sidebar">
        <div id="hud-header">
            <div id="radar-container"><div class="radar-sweep"></div></div>
            <h1>DEV_OS 4D</h1>
            <div style="color: #ff00ff; font-size: 0.9rem; letter-spacing: 3px; margin-top: 8px;">QUANTUM UPLINK</div>
            <!-- Live Simulated Metrics -->
            <div style="margin-top: 20px; display: flex; justify-content: space-around; font-size: 0.9rem; color: #00ffff; font-family: 'Orbitron', sans-serif;">
                <div style="background: rgba(0,255,255,0.1); padding: 5px 10px; border-radius: 5px; border: 1px solid var(--border-color);">CPU: <span id="cpu-val" style="color: #fff;">42</span>%</div>
                <div style="background: rgba(0,255,255,0.1); padding: 5px 10px; border-radius: 5px; border: 1px solid var(--border-color);">MEM: <span id="mem-val" style="color: #fff;">68</span>%</div>
                <div style="background: rgba(0,255,255,0.1); padding: 5px 10px; border-radius: 5px; border: 1px solid var(--border-color);">NET: <span id="net-val" style="color: #fff;">12</span>ms</div>
            </div>
        </div>
        <ul id="nav-links">
            <!-- JS Populated -->
        </ul>
    </div>

    <div id="main-wrapper">
        <div id="mobile-header">
            <h2 style="margin: 0; color: #00ffff; font-family: 'Orbitron', sans-serif;"><i class="fa-brands fa-space-awesome"></i> DEV_OS 4D</h2>
            <button id="menu-toggle" style="background: rgba(0,255,255,0.1); border: 1px solid #00ffff; color: #00ffff; padding: 8px 15px; font-size: 1.5rem; border-radius: 5px;"><i class="fa-solid fa-bars"></i></button>
        </div>
        <div id="content-scroll">
            <div id="content">
                <!-- JS Populated -->
            </div>
        </div>
    </div>
</div>

<div id="ai-widget">
    <div id="ai-chat-box">
        <div id="ai-chat-header">
            <h3><i class="fa-solid fa-brain"></i> HOLO_AI LINK</h3>
            <button id="close-chat" style="background:none; border:none; color:#ff3300; font-size:1.8rem; cursor:pointer;"><i class="fa-solid fa-power-off"></i></button>
        </div>
        <div id="ai-messages">
            <div class="chat-msg msg-ai"><strong>[4D NEURAL MATRIX]</strong><br><br>System initialized. Enter command.</div>
        </div>
        <div id="ai-input-area">
            <input type="text" id="ai-input" placeholder="> Initialize sequence..." autocomplete="off">
            <button id="ai-send"><i class="fa-solid fa-paper-plane"></i></button>
        </div>
    </div>
    <button id="ai-toggle"><i class="fa-solid fa-robot"></i></button>
</div>

<script>
// Live Metrics Simulation
setInterval(() => {
    document.getElementById('cpu-val').innerText = Math.floor(Math.random() * 40) + 20;
    document.getElementById('mem-val').innerText = Math.floor(Math.random() * 20) + 60;
    document.getElementById('net-val').innerText = Math.floor(Math.random() * 15) + 5;
}, 1500);

// Initialize Vanta safely inside Try/Catch
try {
    if(typeof VANTA !== 'undefined') {
        VANTA.NET({
          el: "#vanta-bg",
          mouseControls: true,
          touchControls: true,
          gyroControls: true,
          minHeight: 200.00,
          minWidth: 200.00,
          scale: 1.00,
          scaleMobile: 1.00,
          color: 0x00ffff,
          backgroundColor: 0x010308,
          points: 15.00,
          maxDistance: 20.00,
          spacing: 18.00
        });
    }
} catch(e) {
    console.error("Vanta failed to load:", e);
}

// Data
const markdownFiles = {
"@

$html_template_bottom = @"
};

function decodeBase64Utf8(base64) {
    try {
        const binString = atob(base64);
        const bytes = new Uint8Array(binString.length);
        for (let i = 0; i < binString.length; i++) {
            bytes[i] = binString.charCodeAt(i);
        }
        return new TextDecoder().decode(bytes);
    } catch(e) {
        console.error("Base64 decoding failed:", e);
        return "Error decoding content.";
    }
}

const navLinks = document.getElementById('nav-links');
const contentArea = document.getElementById('content');
const contentScroll = document.getElementById('content-scroll');
const sidebar = document.getElementById('hud-sidebar');
const menuToggle = document.getElementById('menu-toggle');

const icons = ["fa-layer-group", "fa-code-merge", "fa-docker", "fa-network-wired", "fa-aws", "fa-chart-line", "fa-server", "fa-satellite-dish", "fa-user-astronaut", "fa-book-journal-whills"];

let firstKey = null;
const sortedKeys = Object.keys(markdownFiles).sort((a, b) => {
    const numA = parseInt(a.match(/PART_(\d+)/)?.[1] || 0);
    const numB = parseInt(b.match(/PART_(\d+)/)?.[1] || 0);
    return numA - numB;
});

let index = 0;
for (const filename of sortedKeys) {
    if (!firstKey) firstKey = filename;
    let displayName = filename.replace('.md', '').replace(/_/g, ' ');
    if(displayName.startsWith('PART ')) displayName = displayName.replace('PART ', 'SYS_MOD_');
    
    const li = document.createElement('li');
    li.innerHTML = `<i class="fa-solid \${icons[index % icons.length]}"></i> &nbsp; \${displayName}`;
    li.onclick = () => loadContent(filename, li);
    navLinks.appendChild(li);
    index++;
}

function loadContent(filename, listElement) {
    Array.from(navLinks.children).forEach(child => child.classList.remove('active'));
    listElement.classList.add('active');
    
    const mdRaw = decodeBase64Utf8(markdownFiles[filename]);
    
    let htmlContent = "<h2>Content Load Error</h2>";
    try {
        if(typeof marked !== 'undefined') {
            htmlContent = marked.parse(mdRaw);
        } else {
            htmlContent = "<pre>" + mdRaw + "</pre>"; // Fallback if marked fails
        }
    } catch(e) {
        console.error("Marked parsing failed:", e);
    }
    
    contentArea.innerHTML = `<div class="tilt-card">\${htmlContent}</div>`;
    
    try {
        if(typeof VanillaTilt !== 'undefined') {
            VanillaTilt.init(document.querySelectorAll(".tilt-card"), {
                max: 2, speed: 600, glare: true, "max-glare": 0.1, perspective: 1500
            });
        }
    } catch(e) { console.error("VanillaTilt failed:", e); }
    
    try {
        if(typeof Prism !== 'undefined') Prism.highlightAllUnder(contentArea);
    } catch(e) { console.error("Prism failed:", e); }
    
    contentScroll.scrollTop = 0;
    if(window.innerWidth <= 900) sidebar.classList.remove('open');
}

menuToggle.addEventListener('click', () => { sidebar.classList.toggle('open'); });

// Trigger first load
if (firstKey && navLinks.firstChild) {
    setTimeout(() => {
        loadContent(firstKey, navLinks.firstChild);
    }, 100);
}

// AI Chat Logic
const aiToggle = document.getElementById('ai-toggle');
const aiChatBox = document.getElementById('ai-chat-box');
const closeChat = document.getElementById('close-chat');
const aiInput = document.getElementById('ai-input');
const aiSend = document.getElementById('ai-send');
const aiMessages = document.getElementById('ai-messages');

aiToggle.addEventListener('click', () => {
    aiChatBox.style.display = aiChatBox.style.display === 'flex' ? 'none' : 'flex';
    if(aiChatBox.style.display === 'flex') aiInput.focus();
});
closeChat.addEventListener('click', () => { aiChatBox.style.display = 'none'; });

function addMessage(text, isUser = false) {
    const msgDiv = document.createElement('div');
    msgDiv.className = 'chat-msg ' + (isUser ? 'msg-user' : 'msg-ai');
    msgDiv.innerHTML = text;
    aiMessages.appendChild(msgDiv);
    aiMessages.scrollTop = aiMessages.scrollHeight;
}

function handleSend() {
    const text = aiInput.value.trim();
    if(!text) return;
    addMessage(text, true);
    aiInput.value = '';
    
    const typingId = "typing-" + Date.now();
    addMessage(`<div id="\${typingId}" style="color:#00ffff;"><i class="fa-solid fa-spinner fa-spin"></i> Processing...</div>`, false);
    
    setTimeout(() => {
        const el = document.getElementById(typingId);
        if(el) el.parentElement.remove();
        addMessage("<strong>[ANALYSIS COMPLETE]</strong><br><br>Command received. The system is operating at optimal parameters.", false);
    }, 1200);
}

aiSend.addEventListener('click', handleSend);
aiInput.addEventListener('keypress', (e) => { if(e.key === 'Enter') handleSend(); });
</script>
</body>
</html>
"@

$files = Get-ChildItem ".\DevOps_Complete_Universe\*.md"
$outPath = ".\devops_4d.html"

# Remove the file if it exists so we rewrite clean
if (Test-Path $outPath) { Remove-Item $outPath }

Set-Content -Path $outPath -Value $html_template_top -Encoding UTF8

$count = $files.Count
$i = 0
foreach ($f in $files) {
    $i++
    $bytes = [System.IO.File]::ReadAllBytes($f.FullName)
    $b64 = [Convert]::ToBase64String($bytes)
    $name = $f.Name
    
    # Do not add trailing comma on the very last item, just to be safe
    if ($i -eq $count) {
        Add-Content -Path $outPath -Value "`"$name`": `"$b64`"" -Encoding UTF8
    } else {
        Add-Content -Path $outPath -Value "`"$name`": `"$b64`"," -Encoding UTF8
    }
}

Add-Content -Path $outPath -Value $html_template_bottom -Encoding UTF8
Write-Host "Generated devops_4d.html safely."
