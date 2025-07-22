<?php
session_start();
require_once '../includes/db.php';
require_once '../includes/auth.php';
require_once '../includes/sidebar.php';

if (!isset($_SESSION['user_id'])) {
    header('Location: index.php');
    exit();
}

$user_id = $_SESSION['user_id'] ?? null;
$user = null;

if ($user_id) {
    $stmt = $pdo->prepare("SELECT * FROM players WHERE ID = ?");
    $stmt->execute([$user_id]);
    $user = $stmt->fetch();
}

if (!$user) {
    $user = [
        'Nome' => 'Visitante',
        'created_at' => date('Y-m-d H:i:s')
    ];
}

$character_data = [];

if ($user_id) {
    $complete_data = getPlayerCompleteData($user_id);
    
    if ($complete_data && $complete_data['player']) {
        $player_data = $complete_data['player'];
        
        $character_data = [
            'name' => $player_data['Nick'] ?? 'Sem Nome',
            'level' => $player_data['Level'] ?? 1,
            'respect' => $player_data['Respeito'] ?? 0,
            'money' => $player_data['Dinheiro'] ?? 0,
            'bank' => $player_data['Banco'] ?? 0,
            'gold' => $player_data['Moedas'] ?? 0,
            'properties' => $complete_data['total_properties'],
            'vehicles' => $complete_data['vehicles_count'],
            'organizations' => $complete_data['factions_count'],
            'phone' => $player_data['Telefone'] ?? 'Não informado',
            'email' => $player_data['Email'] ?? 'Não informado',
            'last_login' => $player_data['UltimoLogin'] ?? date('Y-m-d H:i:s'),
            'skin' => getPlayerSkin($user_id),
            'hours' => $player_data['HorasJogadas'] ?? 0,
            'kills' => $player_data['Kills'] ?? 0,
            'deaths' => $player_data['Deaths'] ?? 0
        ];
    }
}

if (empty($character_data)) {
    $character_data = [
        'name' => 'Sem Personagem',
        'level' => 1,
        'respect' => 0,
        'money' => 0,
        'bank' => 0,
        'gold' => 0,
        'properties' => 0,
        'vehicles' => 0,
        'organizations' => 0,
        'phone' => 'Não informado',
        'email' => 'Não informado',
        'last_login' => date('Y-m-d H:i:s'),
        'skin' => 1,
        'hours' => 0,
        'kills' => 0,
        'deaths' => 0
    ];
}

$spouse = getPlayerSpouse($user_id);
$is_vip = getPlayerVIP($user_id);
$is_socio = getPlayerSocio($user_id);
$house = getPlayerHouse($user_id);
$business = getPlayerBusiness($user_id);
$farm_exists = function_exists('getPlayerFarm') ? getPlayerFarm($user_id) : 'Nenhuma';
$organization = getPlayerOrganization($user_id);
$has_jetpack = getPlayerItem($user_id, 'Jetpack');
$has_notebook = getPlayerItem($user_id, 'Notebook');
$has_galao = getPlayerItem($user_id, 'Galao');
?>

<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="Windows-1252"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Phoenix OMP - Dashboard</title>
    <meta name="description" content="Phoenix OMP - O melhor servidor RPG do SA:MP. Entre no nosso universo e viva a experiência Phoenix."/>
    <meta name="keywords" content="SAMP, Phoenix, OMP, RPG, Servidor, GTA, SA"/>
    <link rel="icon" href="../assets/img/favicon.ico" type="image/x-icon" sizes="256x256"/>
    
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <!-- CSS Phoenix -->
    <link rel="stylesheet" href="../assets/css/theme.css">
    
    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body class="w-full min-w-0 break-words">
    <div class="w-full min-w-0 break-words h-full">
        <!-- Loading Screen - Baseado no BPS -->
        <div class="loading-screen" id="loadingScreen">
            <div class="loading-content">
                <img src="https://media.discordapp.net/attachments/1389673748457848853/1389790205153906762/ic_launcher_foreground.webp?ex=6869323d&is=6867e0bd&hm=9ad04f5387ee8ac198df8358c6b62a1b85d2d730bd12e38b128ed2457caaf22a&=&format=webp&width=1202&height=676" alt="Phoenix Logo" class="phoenix-logo-animated" style="margin-bottom: 1.5rem; width: 80px; max-width: 18vw;">
                <div class="loading-bar">
                    <div class="loading-progress"></div>
                </div>
                <p class="loading-text">Buscando seus dados</p>
            </div>
        </div>

        <!-- Mobile Menu Toggle -->
        <button class="mobile-menu-toggle" id="mobileMenuToggle">
            <i class="fas fa-bars"></i>
        </button>

        <!-- Dashboard Container -->
        <div class="dashboard-container" id="dashboardContainer">
            <!-- Main Content -->
            <main class="main-content">
                <div class="dashboard-header-bps">
                    <div class="dashboard-header-left">
                        <span class="dashboard-header-title">Dashboard</span>
                    </div>
                    <div class="dashboard-header-right">
                        <button class="dashboard-header-btn"><i class="fas fa-bell"></i></button>
                        <div class="dashboard-header-user" style="position: relative;">
                            <span class="dashboard-header-username"><?= htmlspecialchars($character_data['name']) ?></span>
                            <img class="dashboard-header-avatar" src="<?= getSkinUrl($character_data['skin']) ?>" alt="Avatar" onerror="this.src='<?= getSkinUrl(1) ?>'">
                            <button class="dashboard-header-dropdown" id="profileDropdownBtn"><i class="fas fa-chevron-down"></i></button>
                            <div class="profile-dropdown" id="profileDropdown">
                              <div class="profile-dropdown-header">
                                <span class="profile-dropdown-username"><?= htmlspecialchars($character_data['name']) ?></span>
                                <span class="profile-dropdown-server">SERVIDOR 1</span>
                              </div>
                              <div class="profile-dropdown-balance">
                                <span class="profile-dropdown-balance-label">MOEDAS</span>
                                <span class="profile-dropdown-balance-value"><?= $character_data['gold'] ?></span>
                              </div>
                              <div class="profile-dropdown-actions">
                                <a href="#" class="profile-dropdown-action"><i class="fas fa-cog"></i> Configurações</a>
                                <a href="logout.php" class="profile-dropdown-action logout"><i class="fas fa-sign-out-alt"></i> Sair</a>
                              </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="dashboard-main-flex dashboard-responsive">
                    <div class="dashboard-col-left">
                        <div class="card-personagem-bps">
                            <div class="card-personagem-avatar">
                                <img src="<?= getSkinUrl($character_data['skin']) ?>" alt="Skin do Jogador" onerror="this.src='<?= getSkinUrl(1) ?>'">
                            </div>
                            <div class="card-personagem-nome"> <?= htmlspecialchars($character_data['name']) ?> </div>
                            <div class="card-personagem-familia">Nenhum</div>
                            <div class="card-personagem-nivel-box">
                                <span class="card-personagem-nivel">Nível <?= $character_data['level'] ?></span>
                                <div class="card-personagem-barra-respeito">
                                    <div class="card-personagem-barra" style="width: <?= min(100, round(($character_data['respect'] / 100) * 100)) ?>%"></div>
                                </div>
                                <span class="card-personagem-respeitos">Respeitos: <?= $character_data['respect'] ?>/100</span>
                            </div>
                        </div>
                        <div class="card-info-bps">
                            <div class="card-info-item"><i class="fas fa-gem"></i> MOEDAS VIP <span><?= $character_data['gold'] ?></span></div>
                            <div class="card-info-item"><i class="fas fa-clock"></i> HORAS JOGADAS <span><?= $character_data['hours'] ?></span></div>
                            <div class="card-info-item"><i class="fas fa-mobile-alt"></i> TELEFONE <span><?= $character_data['phone'] ?></span></div>
                            <div class="card-info-item"><i class="fas fa-ring"></i> CASADO COM <span><?= $spouse ?></span></div>
                        </div>
                    </div>
                    <div class="dashboard-col-right">
                        <div class="dashboard-grid-bps">
                            <div class="card-bps">
                                <div class="card-bps-title"><i class="fas fa-wallet"></i> Finanças</div>
                                <div class="card-bps-list">
                                    <div class="card-bps-item categoria"><i class="fas fa-money-bill-wave"></i> DINHEIRO <span>R$ <?= number_format($character_data['money'], 0, ',', '.') ?></span></div>
                                    <div class="card-bps-item categoria"><i class="fas fa-university"></i> BANCO <span>R$ <?= number_format($character_data['bank'], 0, ',', '.') ?></span></div>
                                    <div class="card-bps-item categoria"><i class="fas fa-coins"></i> OUROS <span><?= $character_data['gold'] ?> OUROS</span></div>
                                    <div class="card-bps-item categoria"><i class="fas fa-wallet"></i> BALANÇO TOTAL <span>R$ <?= number_format($character_data['money'] + $character_data['bank'], 0, ',', '.') ?></span></div>
                                </div>
                            </div>
                            <div class="card-bps">
                                <div class="card-bps-title"><i class="fas fa-home"></i> Propriedades</div>
                                <div class="card-bps-list">
                                    <div class="card-bps-item categoria"><i class="fas fa-tractor"></i> FAZENDA <span><?= $farm_exists ?></span></div>
                                    <div class="card-bps-item categoria"><i class="fas fa-building"></i> EMPRESA <span><?= $business ?></span></div>
                                    <div class="card-bps-item categoria"><i class="fas fa-home"></i> CASA <span><?= $house ?></span></div>
                                    <div class="card-bps-item categoria"><i class="fas fa-shield-alt"></i> ORGANIZAÇÃO <span><?= $organization ?></span></div>
                                </div>
                            </div>
                            <div class="card-bps">
                                <div class="card-bps-title"><i class="fas fa-chart-bar"></i> Estatísticas</div>
                                <div class="card-bps-list">
                                    <div class="card-bps-item categoria"><i class="fas fa-skull-crossbones"></i> MATOU <span><?= $character_data['kills'] ?></span></div>
                                    <div class="card-bps-item categoria"><i class="fas fa-skull"></i> MORREU <span><?= $character_data['deaths'] ?></span></div>
                                    <div class="card-bps-item categoria"><i class="fas fa-bullseye"></i> K/D <span><?= $character_data['deaths'] > 0 ? number_format($character_data['kills'] / $character_data['deaths'], 2, ',', '.') : '0.00' ?></span></div>
                                </div>
                            </div>
                            <div class="card-bps">
                                <div class="card-bps-title"><i class="fas fa-box"></i> Itens</div>
                                <div class="card-bps-list">
                                    <div class="card-bps-item categoria"><i class="fas fa-jet-fighter"></i> JETPACK <span><?= $has_jetpack ? 'SIM' : 'NÃO' ?></span></div>
                                    <div class="card-bps-item categoria"><i class="fas fa-gas-pump"></i> GALÃO DE GASOLINA <span><?= $has_galao ? 'SIM' : 'NÃO' ?></span></div>
                                    <div class="card-bps-item categoria"><i class="fas fa-laptop"></i> NOTEBOOK <span><?= $has_notebook ? 'SIM' : 'NÃO' ?></span></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- jQuery -->
    <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>

    <script>
        $(document).ready(function() {
            // Simular carregamento como no BPS
            setTimeout(function() {
                $('#loadingScreen').fadeOut(500);
                $('#dashboardContainer').fadeIn(500);
            }, 2000);

            // Mobile menu toggle
            $('#mobileMenuToggle').click(function() {
                $('#sidebar').toggleClass('open');
            });

            // Close sidebar when clicking outside on mobile
            $(document).click(function(e) {
                if ($(window).width() <= 768) {
                    if (!$(e.target).closest('#sidebar, #mobileMenuToggle').length) {
                        $('#sidebar').removeClass('open');
                    }
                }
            });

            // Add hover effects to cards
            $('.dashboard-card').hover(
                function() {
                    $(this).addClass('slide-in');
                },
                function() {
                    $(this).removeClass('slide-in');
                }
            );

            // Animate respect bar on load
            setTimeout(function() {
                $('.respect-fill').each(function() {
                    var width = $(this).css('width');
                    $(this).css('width', '0%');
                    $(this).animate({
                        width: width
                    }, 1000);
                });
            }, 2500);

            // Add click effects to stat items
            $('.stat-item').click(function() {
                $(this).addClass('slide-in');
                setTimeout(() => {
                    $(this).removeClass('slide-in');
                }, 300);
            });

            // Smooth scrolling for navigation
            $('.nav-link').click(function(e) {
                if ($(this).attr('href').startsWith('#')) {
                    e.preventDefault();
                    var target = $($(this).attr('href'));
                    if (target.length) {
                        $('html, body').animate({
                            scrollTop: target.offset().top - 100
                        }, 500);
                    }
                }
            });

            // Auto-hide loading screen if it takes too long
            setTimeout(function() {
                if ($('#loadingScreen').is(':visible')) {
                    $('#loadingScreen').fadeOut(500);
                    $('#dashboardContainer').fadeIn(500);
                }
            }, 5000);
        });

        // Handle window resize
        $(window).resize(function() {
            if ($(window).width() > 768) {
                $('#sidebar').removeClass('open');
            }
        });

        function toggleValue(icon) {
            const valueSpan = icon.parentElement.querySelector('.toggle-value');
            if (valueSpan.classList.contains('hidden')) {
                valueSpan.classList.remove('hidden');
                icon.classList.remove('fa-eye-slash');
                icon.classList.add('fa-eye');
            } else {
                valueSpan.classList.add('hidden');
                icon.classList.remove('fa-eye');
                icon.classList.add('fa-eye-slash');
            }
        }

        // Sidebar submenu toggle igual Shox
        document.addEventListener('DOMContentLoaded', function() {
          document.querySelectorAll('.sidebar-menu .has-submenu > a').forEach(function(el) {
            el.addEventListener('click', function(e) {
              e.preventDefault();
              var parent = el.parentElement;
              parent.classList.toggle('open');
            });
          });
        });
    </script>
</body>
</html> 