<!DOCTYPE html>
<html lang="pt-PT">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Importrut | Importação e Legalização de Veículos</title>
    
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:ital,opsz,wght@0,9..40,400;0,9..40,500;1,9..40,400&family=Plus+Jakarta+Sans:wght@700;800&display=swap" rel="stylesheet">
    
    <script src="https://unpkg.com/lucide@latest"></script>

    <style>
        :root {
            --bg-dark: #0F0E17;
            --surface: #1A1A2E;
            --text-main: #FFFFFE;
            --text-muted: #A7A9BE;
            --accent: #2CB67D;
            --accent-hover: #25A06D;
            --whatsapp: #25D366;
            --error: #FF6B6B;
            --font-head: 'Plus Jakarta Sans', sans-serif;
            --font-body: 'DM Sans', sans-serif;
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            background-color: var(--bg-dark);
            color: var(--text-main);
            font-family: var(--font-body);
            line-height: 1.6;
            overflow-x: hidden;
        }

        h1, h2, h3 { font-family: var(--font-head); }

        .container { max-width: 1200px; margin: 0 auto; padding: 0 20px; }

        /* --- Navbar --- */
        nav {
            padding: 20px 0;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid rgba(255,255,255,0.05);
        }

        .logo { font-size: 1.5rem; font-weight: 800; color: var(--accent); letter-spacing: -1px; }

        /* --- Hero Section --- */
        .hero {
            padding: 100px 0 60px;
            text-align: center;
            background: radial-gradient(circle at top center, #1a1a2e 0%, #0f0e17 70%);
        }

        .hero h1 {
            font-size: clamp(2.5rem, 6vw, 4rem);
            line-height: 1.1;
            margin-bottom: 20px;
            letter-spacing: -2px;
        }

        .hero p {
            color: var(--text-muted);
            font-size: 1.2rem;
            max-width: 600px;
            margin: 0 auto 40px;
        }

        .cta-group {
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            padding: 16px 32px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-primary { background: var(--accent); color: var(--bg-dark); }
        .btn-primary:hover { background: var(--accent-hover); transform: translateY(-2px); }

        .btn-whatsapp { background: var(--whatsapp); color: white; }

        /* --- Trust Bar --- */
        .trust-bar {
            padding: 40px 0;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            border-top: 1px solid rgba(255,255,255,0.05);
            border-bottom: 1px solid rgba(255,255,255,0.05);
            margin-bottom: 80px;
        }

        .trust-item {
            display: flex;
            align-items: center;
            gap: 12px;
            justify-content: center;
        }

        .trust-item span { font-weight: 500; font-size: 0.9rem; color: var(--text-muted); }

        /* --- Simulator Section --- */
        .simulator-card {
            background: var(--surface);
            border-radius: 16px;
            padding: 40px;
            border: 1px solid rgba(255,255,255,0.05);
            max-width: 800px;
            margin: 0 auto 100px;
        }

        .sim-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-top: 30px;
        }

        .input-group { display: flex; flex-direction: column; gap: 8px; }
        
        label { font-size: 0.85rem; color: var(--text-muted); text-transform: uppercase; letter-spacing: 1px; }

        input, select {
            background: #0F0E17;
            border: 1px solid rgba(255,255,255,0.1);
            padding: 12px;
            border-radius: 6px;
            color: white;
            font-family: inherit;
        }

        .results {
            margin-top: 30px;
            padding: 20px;
            background: rgba(44, 182, 125, 0.1);
            border-radius: 8px;
            display: none;
        }

        .total-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--accent);
        }

        /* --- Sticky WhatsApp --- */
        .whatsapp-float {
            position: fixed;
            bottom: 30px;
            right: 30px;
            background: var(--whatsapp);
            width: 60px;
            height: 60px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 10px 25px rgba(0,0,0,0.3);
            z-index: 1000;
            transition: transform 0.3s ease;
        }
        .whatsapp-float:hover { transform: scale(1.1); }

        @media (max-width: 768px) {
            .sim-grid { grid-template-columns: 1fr; }
            .hero h1 { font-size: 2.5rem; }
        }
    </style>
</head>
<body>

    <div class="container">
        <nav>
            <div class="logo">IMPORTRUT</div>
            <a href="https://wa.me/351900000000" class="btn btn-whatsapp" style="padding: 8px 16px; font-size: 0.9rem;">
                <i data-lucide="message-circle"></i> WhatsApp
            </a>
        </nav>

        <section class="hero">
            <h1>Importe o Seu Carro.<br>Nós Tratamos de Tudo.</h1>
            <p>Do país de origem até à matrícula portuguesa, garantimos um processo rápido, legal e sem burocracias.</p>
            <div class="cta-group">
                <a href="#simulator" class="btn btn-primary">Simular ISV Grátis</a>
                <a href="#services" class="btn" style="border: 1px solid var(--text-muted);">Ver Serviços</a>
            </div>
        </section>

        <div class="trust-bar">
            <div class="trust-item"><i data-lucide="check-circle" color="#2CB67D"></i> <span>200+ Veículos</span></div>
            <div class="trust-item"><i data-lucide="star" color="#2CB67D"></i> <span>4.9 Google Reviews</span></div>
            <div class="trust-item"><i data-lucide="shield" color="#2CB67D"></i> <span>Processo 100% Legal</span></div>
            <div class="trust-item"><i data-lucide="clock" color="#2CB67D"></i> <span>Entrega em 30 dias</span></div>
        </div>

        <section id="simulator" class="simulator-card">
            <h2 style="text-align:center; margin-bottom: 10px;">Simulador ISV 2026</h2>
            <p style="text-align:center; color: var(--text-muted); font-size: 0.9rem;">Valores estimados baseados no Código do Imposto sobre Veículos.</p>
            
            <div class="sim-grid">
                <div class="input-group">
                    <label>Tipo de Combustível</label>
                    <select id="fuel">
                        <option value="gasolina">Gasolina</option>
                        <option value="gasoleo">Gasóleo (Diesel)</option>
                        <option value="hibrido">Híbrido / Plug-in</option>
                        <option value="eletrico">Elétrico</option>
                    </select>
                </div>
                <div class="input-group">
                    <label>Cilindrada (cm³)</label>
                    <input type="number" id="cc" placeholder="Ex: 1995">
                </div>
                <div class="input-group">
                    <label>Emissões CO2 (g/km)</label>
                    <input type="number" id="co2" placeholder="Ex: 120">
                </div>
                <div class="input-group">
                    <label>Idade do Veículo</label>
                    <select id="age">
                        <option value="0.90">Até 1 ano (10%)</option>
                        <option value="0.80">1 a 2 anos (20%)</option>
                        <option value="0.72">2 a 3 anos (28%)</option>
                        <option value="0.65">3 a 4 anos (35%)</option>
                        <option value="0.48">Mais de 5 anos (52%)</option>
                    </select>
                </div>
            </div>

            <button onclick="calculateISV()" class="btn btn-primary" style="width:100%; margin-top:30px; justify-content:center;">Calcular Imposto</button>

            <div id="results" class="results">
                <div class="total-row">
                    <span>ISV Estimado:</span>
                    <span id="total-val">0.00€</span>
                </div>
                <p style="font-size: 0.8rem; color: var(--text-muted); margin-top:10px;">*Este valor inclui a redução por idade. Para carros a gasóleo, acresce taxa de partículas se aplicável.</p>
            </div>
        </section>
    </div>

    <a href="https://wa.me/351900000000" class="whatsapp-float">
        <i data-lucide="message-circle" color="white" size="32"></i>
    </a>

    <script>
        // Initialize Lucide Icons
        lucide.createIcons();

        function calculateISV() {
            const fuel = document.getElementById('fuel').value;
            const cc = parseFloat(document.getElementById('cc').value) || 0;
            const co2 = parseFloat(document.getElementById('co2').value) || 0;
            const ageDiscount = parseFloat(document.getElementById('age').value);

            if (fuel === 'eletrico') {
                displayResult(0);
                return;
            }

            // Simplified 2026 Logic Table (Representative)
            let taxCC = 0;
            if (cc <= 1000) taxCC = cc * 1.05;
            else if (cc <= 1250) taxCC = (cc * 4.70) - 2800;
            else taxCC = (cc * 9.00) - 5000;

            let taxCO2 = 0;
            if (co2 <= 110) taxCO2 = (co2 * 4.20) - 380;
            else if (co2 <= 145) taxCO2 = (co2 * 48.00) - 5200;
            else taxCO2 = (co2 * 180) - 15000;

            let total = taxCC + taxCO2;

            // Hybrid reduction
            if (fuel === 'hibrido') total = total * 0.60; 

            // Age reduction
            const finalISV = total * (1 - (1 - ageDiscount));

            displayResult(finalISV > 0 ? finalISV : 0);
        }

        function displayResult(value) {
            const resDiv = document.getElementById('results');
            const valSpan = document.getElementById('total-val');
            resDiv.style.display = 'block';
            valSpan.innerText = new Intl.NumberFormat('pt-PT', { style: 'currency', currency: 'EUR' }).format(value);
            
            // Auto-scroll to results
            resDiv.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
        }
    </script>
</body>
</html>
