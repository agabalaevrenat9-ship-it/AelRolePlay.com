<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Аэлиндор — Королевство Фэнтези</title>
    <link rel="stylesheet" href="styles.css">
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <header class="hero">
        <div class="overlay"></div>
        <div class="header-content">
            <h1>Аэлиндор</h1>
            <p class="subtitle">Королевство, где рождаются легенды</p>
        </div>
    </header>

    <main>
        <section class="welcome">
            <h2>Добро пожаловать в земли Аэлиндора!</h2>
            <p>О, доблестные странники и мудрые чародеи! Добро пожаловать в земли <strong>Аэлиндора</strong> — королевства, где звон мечей сливается с шепотом древних рун, а в туманных долинах таятся тайны забытых эпох.</p>
            <p>Здесь ваш клинок, перо или магический посох станут ключом к легендам. Объединяйтесь с союзниками, заключайте договоры с королями‑чародеями, исследуйте руины драконьих храмов — или плетите интриги в тени дворцовых галерей.</p>
            <p>Да хранит вас Свет, и да не коснётся вас проклятие Тёмных Болот!</p>
        </section>

        <section class="races">
            <h2>30 рас средневекового фэнтези</h2>
            <div class="grid">
                <div class="race-card">
                    <i class="fas fa-user"></i>
                    <h3>Люди</h3>
                    <p>Вездесущие торговцы, воины и учёные. Гибкие, амбициозные, без магических даров от природы.</p>
                </div>
                <!-- Остальные расы добавляются аналогично (см. полный список ниже) -->
            </div>
        </section>

        <section class="currency">
            <h2>Валюта и экономика Аэлиндора</h2>
            <div class="coins">
                <div class="coin">
                    <i class="fas fa-coins"></i>
                    <h3>Золотой дракон</h3>
                    <p>1 золотой = 10 серебряных. Для сделок с дворянами и магами.</p>
                </div>
                <div class="coin">
                    <i class="fas fa-coins"></i>
                    <h3>Серебряный грифон</h3>
                    <p>1 серебряный = 10 медных. Монета торговцев и наёмников.</p>
                </div>
                <div class="coin">
                    <i class="fas fa-coins"></i>
                    <h3>Медный лист</h3>
                    <p>Для простых горожан. На него купишь хлеб или кружку эля.</p>
                </div>
            </div>
            <h3>Другие формы обмена:</h3>
            <ul class="exchange-list">
                <li><i class="fas fa-gem"></i> Драгоценные камни (рубины, сапфиры)</li>
                <li><i class="fas fa-crystal-ball"></i> Магические кристаллы</li>
                <li><i class="fas fa-paw"></i> Шкуры зверей</li>
                <li><i class="fas fa-handshake"></i> Долги чести</li>
            </ul>
        </section>
    </main>

    <footer>
        <p>&copy; 2025 Королевство Аэлиндор. Да пребудет с вами удача!</p>
    </footer>
</body>
</html>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Cormorant Garamond', serif;
    line-height: 1.6;
    color: #333;
    background-color: #f5f0e6;
}

.hero {
    position: relative;
    height: 400px;
    background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.7)),
               url('https://via.placeholder.com/1920x400/4B3621/FFFFFF?text=Medieval+Landscape') no-repeat center/cover;
}

.overlay {
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(75, 54, 33, 0.6);
}

.header-content {
    position: relative;
    text-align: center;
    color: white;
    padding-top: 120px;
}

.header-content h1 {
    font-size: 4rem;
    margin-bottom: 10px;
    text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.7);
}

.subtitle {
    font-size: 1.5rem;
    opacity: 0.9;
}

main {
    max-width: 1100px;
    margin: 40px auto;
    padding: 0 20px;
}

section {
    margin-bottom: 60px;
}

h2 {
    text-align: center;
    font-size: 2.2rem;
    margin-bottom: 30px;
    color: #7a5c3c;
    text-transform: uppercase;
    letter-spacing: 1px;
}

.welcome p {
    margin-bottom: 15px;
    font-size: 1.1rem;
}

.grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: 25px;
    padding: 10px;
}

.race-card {
    background: #fff;
    border-radius: 8px;
    padding: 20px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
    transition: transform 0.3s;
}

.race-card:hover {
    transform: translateY(-5px);
}

.race-card i {
    font-size: 2.5rem;
    color: #8b5a2b;
    margin-bottom: 15px;
}

.race-card h3 {
    color: #5d4037;
    margin-bottom: 10px;
}

.coins {
    display: flex;
    flex-wrap: wrap;
    justify-content: center;
    gap: 30px;
    margin-top: 20px;
}

.coin {
    background: #d4af37;
    color: #8b4513;
    padding: 25px;
    border-radius: 12px;
    text-align: center;
    min-width: 220px;
    box-shadow: 0 6px 12px rgba(212, 175, 55, 0.4);
}

.coin i {
    font-size: 3rem;
    margin-bottom: 15px;
}

.coin h3 {
    font-size: 1.4rem;
    margin-bottom: 10px;
}

.exchange-list 
