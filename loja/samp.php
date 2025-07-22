<?php
header('Content-Type: text/html; charset=Windows-1252');
require_once 'config.php';

require_once 'funcoes_skin.php';

session_start();

$usuario_logado = isset($_SESSION['usuario_id']) && !empty($_SESSION['usuario_id']);

if (!$usuario_logado) {
    header('Location: index.php');
    exit;
}

if ($usuario_logado && (!isset($_SESSION['username']) || !isset($_SESSION['skin']) || !isset($_SESSION['level']) || !isset($_SESSION['moedas']) || !isset($_SESSION['vip']))) {
    try {
        $stmt = $pdo->prepare("SELECT ID, Nick, Moedas, Level, VIP, Skin, Admin, Helper FROM players WHERE ID = ?");
        $stmt->execute([$_SESSION['usuario_id']]);
        $jogador = $stmt->fetch(PDO::FETCH_ASSOC);
        
        if ($jogador) {
            $_SESSION['username'] = $jogador['Nick'];
            $_SESSION['skin'] = $jogador['Skin'];
            $_SESSION['level'] = $jogador['Level'];
            $_SESSION['moedas'] = $jogador['Moedas'];
            $_SESSION['vip'] = $jogador['VIP'];
            $_SESSION['admin'] = $jogador['Admin'];
            $_SESSION['helper'] = $jogador['Helper'];
        }
    } catch (Exception $e) {
        error_log("Erro ao buscar dados do jogador: " . $e->getMessage());
    }
}

try {
    $stmt = $pdo->prepare("SELECT * FROM loja_produtos WHERE ativo = 1 ORDER BY preco ASC");
    $stmt->execute();
    $produtos = $stmt->fetchAll(PDO::FETCH_ASSOC);
} catch (Exception $e) {
    $produtos = [];
    error_log("Erro ao buscar produtos: " . $e->getMessage());
}
?>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
        <meta charset="Windows-1252">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        
        <title>SA:MP - Rede Phoenix</title>
    
        <link href="templates/209/css/style.min.html" rel="stylesheet">
        <link rel="shortcut icon" href="image/iconrp.png">
    
        <script type="text/javascript">
            var _gaq = _gaq || [];
            
            _gaq.push(['_setAccount', 'UA-36735942-3']);
            _gaq.push(['_trackPageview']);
            
                        
            (function() {
                var ga = document.createElement('script'); ga.type = 'text/javascript'; ga.async = true;
                ga.src = ('https:' == document.location.protocol ? 'https://ssl' : 'http://www') + '.google-analytics.com/ga.js';
                var s = document.getElementsByTagName('script')[0]; s.parentNode.insertBefore(ga, s);
            })();
        </script>
        
        <!-- CUSTOM CSS & IMPORTS -->
        <link rel="preconnect" href="https://fonts.googleapis.com/">
        <link rel="preconnect" href="https://fonts.gstatic.com/" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Barlow:ital,wght@1,900&amp;family=Rubik:wght@400;700&amp;display=swap" rel="stylesheet">
        <link rel="stylesheet" href="../use.fontawesome.com/releases/v5.15.4/css/all.css" integrity="sha384-DyZ88mC6Up2uqS4h/KRgHuoeGwBcD4Ng9SiP4dIRy0EXTlnuz47vAwmeGwVChigm" crossorigin="anonymous">
        <style>/*OVERRIDE*/.nav > li > a {padding: 0;} .nav > li > a:hover, .nav > li > a:focus {background: transparent;} select:active, select:focus, select:hover, select {outline: none;} .nav:before {content: none;} .nav:after {content: none;} .panel {margin: 0;} .container:after {content: none;} @media (min-width: 1200px) {.container {width: var(--container-width);}} @media (min-width: 768px) {.container {width:100%;} .body .content, .body .sidebar {width: 100%; float: none;}} .btn:focus, .btn:active:focus, .btn.active:focus .btn:active, .btn.active {outline: none; color: var(--color-title);} .btn:hover, .btn:focus, .btn:active {color: var(--color-title);} input:focus, input:active, input:hover {outline: none;} body, .btn {line-height: 1.25em} .body .sidebar {position: static !important;} .body .content, .body .sidebar {width: 100%; float: none; padding: 0;} .body {padding: 0} .body::before, .body::after {content: none;} a:active, a:focus {text-decoration: none;}
/************************
VARIABLES
************************/
:root {
    --color-primary: var(--color-blue);
    --color-secondary: var(--color-yellow);
    --color-accent: #9e6bff;
 
    /* Darkmode Colors */
    --color-bg-900: var(--color-black-900);
    --color-bg-700: var(--color-black-700);
    --color-bg-500: var(--color-black-500);
    --color-border: var(--color-dark-border);
    --color-text: var(--color-dark-text);
    --color-title: var(--color-dark-title);
 
    --font-size: 100%;
    --font-family-title: 'Barlow', sans-serif;
    --font-family-text: 'Rubik', sans-serif;
 
    --border-width: 1px;
    --border: var(--border-width) solid var(--color-border);
    --border-hover: var(--border-width) solid #414160;
    --border-glow: var(--border-width) solid rgba(255, 255, 255, .35);
    --border-glow-hover: var(--border-width) solid rgba(255, 255, 255, .5);
    --border-radius: .5rem;
 
    --transition: all .2s ease-in-out;
 
    --container-width: 1200px;
 
    --spacing-xs: .5rem;
    --spacing-s: 1rem;
    --spacing-m: 2rem;
    --spacing-l: 4rem;
    --spacing-grid: 1.5rem;
    --spacing-markup: 1rem;
    
    /* Colors */
    --color-blue: #971aeb;
    --color-yellow: #971aeb;
    --color-pink: #9e6bff;
    --color-red: #971aeb;
    --color-green: #971aeb;
 
    /* Blacks */
    --color-black-900: #242431;
    --color-black-700: #1A1A26;
    --color-black-500: #242431;
 
    /* Whites */
    --color-white-900: #F8F8FA;
    --color-white-700: #EEEEF4;
    --color-white-500: #E0E0E9;
 
    /* Darkmode & Lightmode */
    --color-dark-border: #32324A;
    --color-dark-text: #CFCCE0;
    --color-dark-title: #FFFFFF;
    --color-light-border: #D8D8E1;
    --color-light-text: #28282E;
    --color-light-title: #000000;

 }
 
 @media only screen and (max-width: 800px) {
    :root {
       --spacing-s: .75rem;
       --spacing-m: 1.5rem;
       --spacing-l: 3rem;
       --spacing-grid: 1rem;
    }
 }
 
 /* Lightmode Colors */
 [data-darkmode="false"] {
    --color-bg-900: var(--color-white-900);
    --color-bg-700: var(--color-white-700);
    --color-bg-500: var(--color-white-500);
    --color-border: var(--color-light-border);
    --color-text: var(--color-light-text);
    --color-title: var(--color-light-title);
 }
 
 /************************
 ANIMATIONS & TRANSITIONS
 ************************/
 @media only screen and (min-width: 800px) {
    .cursorAura {
       position: relative;
       cursor: pointer;
       overflow: hidden;
    }
    .cursorAura::after {
       content: "";
       position: absolute;
       top: calc(var(--y, 0) * 1px);
       left: calc(var(--x, 0) * 1px);
       transform: translate(-50%, -50%);  
       width: 100%;
       padding-bottom: 100%;
       border-radius: 50%;
       background: rgb(255,255,255);
       background: radial-gradient(rgba(255,255,255,1) 0%, rgba(255,255,255,0) 80%);
       opacity: 0;
       transition: opacity .2s ease-in-out;
       pointer-events: none;
    }
    .cursorAura:hover::after {
       opacity: 0.15;
    }
    .cursorAura--dim.cursorAura:hover::after {
       opacity: .03;
    }
 }
 
 /************************
 GLOBAL
 ************************/
 * {
    margin: 0;
    padding: 0;
    text-decoration: none;
 }
 body, html {
    -webkit-font-smoothing: antialiased;
    font-family: var(--font-family-text);
    font-size: 100%;
    color: var(--color-text);
    background: var(--color-bg-900);
    overflow-x: hidden;
    margin: 0;
 }
 button {
    background: none;
     color: inherit;
     border: none;
     padding: 0;
     font: inherit;
     cursor: pointer;
     outline: inherit;
 }
/* Font */
 h1, h2, h3, h4, h5, h6 {
    font-family: var(--font-family-Arial);
    line-height: 1em;
    text-transform: uppercase;
    color: var(--color-title);
    margin: 0;
 }
 h1 {
    font-size: 3rem;
 }
 h2 {
    font-size: 2rem;
 }
 h3 {
    font-size: 1.5rem;
 }
 h4 {
    font-size: 1rem;
 }
 p, ul, ol {
    line-height: 1.5em;
    margin: 0;
 }
 a {
    color: var(--color-text);
 }
 a:hover {
     text-decoration: none;
     color: var(--color-text);
 }
 input, select {
     display: inline-block;
     font-family: var(--font-family-text);
     color: var(--color-title);
     padding: .75rem 1.5rem;
     background: var(--color-bg-700);
     border: var(--border);
     border-radius: var(--border-radius);
     height: 3rem;
     min-width: calc(3rem + 1ch);
 }
 select {
     -moz-appearance:none;
     -webkit-appearance:none;
     appearance:none;
 }
 /*TEST*/
 .term {
  display: flex;
  gap: 5px;
  padding: 6px 0;
}

.term.small {
  font-size: 12px;
}

.art {
  margin: 10px 0;
  color: #a94442;
  font-size: 12.5px;
}
 .select {
     position: relative;
     width: 100%;
     display: block;
 }
 .select:after {
     font-family: "Font Awesome 5 Free";
     font-weight: 900;
     font-style: normal;
     font-variant: normal;
     -webkit-font-smoothing: antialiased;
     display: inline-block;
     text-rendering: auto;
     line-height: 1;
     content: "\f078";
     position: absolute;
     transform: translate(-50%, -50%);
     top: 50%;
     right: var(--spacing-grid);
 }
 .text--title {
    font-family: var(--font-family-title);
    font-style: italic;
    line-height: 1em;
    text-transform: uppercase;
    color: var(--color-title);
    font-size: 1.25rem;
 }
 .text--small {
    font-size: 1rem;
    opacity: .5;
 }
 img {
    display: inline-block;
 }
 .container {
    max-width: var(--container-width);
    margin: 0 auto;
    padding: 0 var(--spacing-s);
 }
 .container::before {content:none;}
 .unselectable {
    -moz-user-select: none;
    -khtml-user-select: none;
    -webkit-user-select: none;
    -ms-user-select: none;
    user-select: none;
 }
 .iconBoxed {
    display: flex;
    width: 3.5rem;
    height: 3.5rem;
    justify-content: center;
    align-items: center;
    text-align: center;
    border-radius: var(--border-radius);
 }
 .iconBoxed--rounded {
    border-radius: 100%;
    width: 3rem;
    height: 3rem;
 }
 .iconBoxed img, .iconBoxed svg {
    display: inline-block;
    max-width: 2rem;
    max-height: 2rem;
    vertical-align: middle;
 }
 .btn {
    font-family: var(--font-family-title);
    font-style: italic;
    font-size: 1.25rem;
    text-transform: uppercase;
    display: flex;
    align-items: center;
    gap: var(--spacing-s);
    padding: .75rem 1.5rem;
    border-radius: 3rem;
    border: var(--border-width) solid transparent;
    color: var(--color-title);
    height: 3rem;
    transition: var(--transition);
 }
 .btn--primary {
    color: var(--color-title);
    background: var(--color-primary);
 }
 .btn--accent {
     color: var(--color-title);
     background: var(--color-accent);
 }
 .btn--dark {
    color: var(--color-title);
    background: var(--color-bg-900);
    border: var(--border);
 }
 .btn--danger {
     color: var(--color-title);
     background: var(--color-red);
 }
 .btn--primary:hover, .btn--danger:hover, .btn--accent:hover {
     border: var(--border-glow);
 }
 .btn--hideMobile {
     display: flex;
 }
 .btn--showMobile {
     display: none;
 }
 .input--900 {
     background: var(--color-bg-900);
 }
 .tag {
     font-family: var(--font-family-title);
     font-style: italic;
     font-size: 1rem;
     line-height: 1em;
     text-transform: uppercase;
     color: var(--color-title);
     padding: .35rem 1rem;
     display: inline-block;
     border-radius: 2rem;
 }
 .tag--500 {
     background: var(--color-bg-500);
     border: var(--border);
     color: var(--color-text);
 }
 .tag--700 {
     background: var(--color-bg-700);
     border: var(--border);
     color: var(--color-text);
 }
 .tag--900 {
     background: var(--color-bg-900);
     border: var(--border);
     color: var(--color-text);
 }
 .tag--light {
     background: rgba(255,255,255,.2);
     border: var(--border-glow);
 }
 .tag--danger {
     background: var(--color-red);
     border: var(--border-glow);
 }
 .tag--gift {
     background: var(--color-bg-700);
     border: var(--border);
     color: var(--color-accent);
 }
 .tag--left {
     border-radius: 0 2rem 2rem 0;
     padding-left: var(--spacing-grid);
     border-left: 0;
 }
 .tag--right {
     border-radius: 2rem 0 0 2rem;
     padding-right: var(--spacing-grid);
     border-right: 0;
 }
 .price--discounted {
     color: var(--color-red);
     position: relative;
 }
 .price--discounted::before {
     content: "";
     width: calc(.3rem + 100%);
     height: .15rem;
     transform: translateY(-50%);
     position: absolute;
     top: 50%;
     left: -.15rem;
     background: var(--color-red);
 }
 .alert {
     position: fixed;
     bottom: 0;
     right: var(--spacing-grid);
     border-radius: var(--border-radius);
     border: var(--border-glow);
     padding: var(--spacing-grid);
     width: 80%;
     z-index: 2;
 }
 .alert::after {
     content: "";
     width: 0;
     height: 100%;
     background: rgba(255,255,255,.1);
     animation-name: alertProgress;
     animation-duration: 5s;
     position: absolute;
     top: 0;
     left: 0;
     border-radius: var(--border-radius);
 }
 .alert button.close {
     display: none;
 }
 .alert--danger {
     background: var(--color-red);
 }
 .alert--success {
     background: var(--color-green);
 }
 @media only screen and (min-width: 800px) {
     .alert {
         width: 500px;
     }
 }
 @media only screen and (max-width: 800px) {
     h1 {
         font-size: 2rem;
     }
     h2 {
        font-size: 1.5rem;
     }
     h3 {
        font-size: 1rem;
     }
     .btn--hideMobile {
         display: none;
     }
     .btn--showMobile {
         display: flex;
     }
  }
 @media only screen and (min-width: 1200px) {
     .container {
         box-sizing: content-box; /* Consistency with Sparox Ghost */
     }
 }
 .menuWrapper {
     position: fixed;
     top: 0;
     right: 0;
     width: 0;
     height: 100vh;
     z-index: 100;
     opacity: 0;
     box-sizing: border-box;
     transition: var(--transition);
     overflow-y: scroll;
     -ms-overflow-style: none;  /* IE and Edge */
     scrollbar-width: none;  /* Firefox */
 }
 .menuWrapper::-webkit-scrollbar {
   display: none;
 }
 .menuWrapper * {
     transition: none;
 }
 .menuWrapper--open {
     width: 80%;
     opacity: 1;
 }
 @media only screen and (min-width: 800px) {
     .menuWrapper--open {
         width: 500px;
         opacity: 1;
     }   
 }
 .collapsible {
     max-height: 0;
     transition: var(--transition);
     overflow: hidden;
 }
 .collapsible--open {
     max-height: 10rem;
 }
 .dropdown {
     position: relative;
 }
 .dropdownMenu {
     display: none;
     border: var(--border);
     border-radius: var(--border-radius);
     background: rgba(0,0,0,.85);
     backdrop-filter: blur(8px);
     -webkit-backdrop-filter: blur(8px);
     list-style-type: none;
     padding: 0;
     margin: 0;
     min-width: 10rem;
     position: absolute;
     top: calc(100% + var(--spacing-xs));
     right: 0;
     z-index: 999;
     padding: var(--spacing-xs) 0;
 }
 .dropdownMenu.dropdownMenu--open {display: block;}
 .dropdownMenu > li > a {
     display: block;
     text-align: left;
     font-family: var(--font-family-title);
     font-style: italic;
     line-height: 1em;
     text-transform: uppercase;
     font-size: 1rem;
     padding: var(--spacing-xs) var(--spacing-s);
     line-height: 1em;
     color: var(--color-title);
     transition: var(--transition);
 }
 .dropdownMenu > .active > a {
     color: var(--color-primary);
     background: none;
 }
 .dropdownMenu a:hover, .dropdown-menu a:focus {
     background: none;
     color: var(--color-primary);
     margin-left: .25rem;
 }
 .module__body strong, .panel__body strong, .modal__body strong, .module__body b, .panel__body b, .modal__body b {
     color: var(--color-title);
 }
 .module__body a, .panel__body a:not(.btn, .iconBoxed), .modal__body a:not(.btn, .iconBoxed) {
     color: var(--color-primary);
     border-bottom: var(--border);
     border-width: 2px;
     transition: var(--transition);
 }
 .module__body a:hover, .panel__body a:not(.btn, .iconBoxed):hover, .modal__body a:not(.btn, .iconBoxed):hover {
     border-color: var(--color-primary);
 }
 .panel__body .package__image a, .panel__body .package__image a:hover {
     border: 0;
 }
 /************************
 HEADER
 ************************/
 /* Social Wrapper */
 .header__socialWrapper {
    background: var(--color-bg-700);
    padding: var(--spacing-xs) 0;
    box-sizing: border-box;
    min-height: 58px; /* Consistency with Sparox Ghost */
    display: flex;
 }
 .header__socialWrapper .container {
    display: flex;
    justify-content: space-between;
    align-items: center;
 }
 .header__socialWrapper a {
     font-size: 1rem;
 }
 .header__socialWrapper .container > a {
     transition: var(--transition);
     color: var(--color-title);
 }
 .header__socialWrapper .container > a:hover {
     color: var(--color-primary);
 }
 .header__socialWrapper i {
     margin-right: var(--spacing-s);
 }
 /* Logo Wrapper */
 .header__logoWrapper {
    background: var(--color-bg-500);
    border: var(--border);
    border-left: 0;
    border-right: 0;
    padding: var(--spacing-m) 0;
 }
 .header__logoWrapper .container {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    justify-content: space-between;
    align-items: center;
 }
 .header__externalLink {
    display: flex;
    align-items: center;
    gap: var(--spacing-grid);
 }
 .header__externalLink .text--title {
    margin-bottom: var(--spacing-xs);
 }
 .header__server {
    text-align: right;
    justify-content: flex-end;
 }
 .header__server .text--title {color: var(--color-secondary);}
 .header__server .iconBoxed {background: var(--color-secondary);}
 .header__discord {
    text-align: left;
 }
 .header__discord .text--title {color: var(--color-primary);}
 .header__discord .iconBoxed {background: var(--color-primary);}
 .header__logo {
    width: 10rem;
    height: 100%;
    margin: 0 auto;
    display: flex;
    align-items: center;
    justify-content: center;
 }
 .header__logo img {
    position: absolute;
    width: 30rem;
    height: auto;
    max-height: 30rem;
    z-index: 2;
 }
 .header__logoBlurred {
    filter: blur(4px);
    -webkit-filter: blur(4px);
    opacity: .1;
    position: absolute;
    width: 20rem;
    height: 20rem;
    object-fit: contain;
    transform: translate(-50%, -50%);
    left: 50%;
    top: 5rem;
    z-index: 1;
    animation: blurGlow 5s ease-in-out infinite;
 }
 .header__cart {
     border-radius: var(--border-radius);
     border: var(--border);
     background: transparent;
     position: relative;
     display: grid;
     align-items: center;
     text-align: left;
     overflow: hidden;
 }
 .header__cart--primary {
     border: var(--border-glow);
     background: var(--color-primary);
     grid-template-columns: 1fr 3.5rem;
     gap: var(--spacing-grid);
 }
 .header__cart .cart__info {
     padding: var(--spacing-s);
 }
 .header__cart .cart__player {
     position: relative;
     width: 100%;
     height: 100%;
 }
 .header__cart--primary p, .header__cart--primary i {
     color: rgba(0,0,0,.4);
 }
 .header__cart p {
     line-height: 1.25em;
 }
 .header__cart h2 {
     font-size: 1.25rem;
     display: flex;
     align-items: center;
     margin-bottom: var(--spacing-xs);
 }
 .header__cart i {
     font-size: 1.1rem;
     margin-right: var(--spacing-xs);
 }
 .header__cart img {
     position: absolute;
     top: var(--spacing-xs);
     width: 100%;
     transition: var(--transition);
 }
 .header__cart:hover img {
     top: var(--border-width);
 }
 .cart__player {
     -webkit-transform: scaleX(-1);
     transform: scaleX(-1);
 }
 .header__mobileMenu {
    background: rgba(0,0,0,.15);
    transition: var(--transition);
 }
 .header__mobileMenu:hover {
     border: var(--border);
 }
 .header__mobileMenu i {
    color: var(--color-title);
 }
 .header__mobileMenu, .header__mobileNav {
    display: none;
 }
 /* Navigation */
 .header__navWrapper {
    background: var(--color-bg-700);
    border-bottom: var(--border);
    padding: var(--spacing-s) 0;
    position: relative;
    z-index: 1;
 }
 .nav {
    list-style-type: none;
    padding: 0;
    margin: 0;
    flex-wrap: wrap;
 }
 .nav a {
    font-family: var(--font-family-title);
    font-style: italic;
    line-height: 1em;
    text-transform: uppercase;
    color: var(--color-title);
    font-size: 1.25rem;
 }
 .nav .active a {
     color: var(--color-primary);
 }
 .nav .dropdown i {
     margin-left: var(--spacing-xs);
 }
 .nav--secondary {
    display: flex;
    gap: var(--spacing-s);
    flex-wrap: wrap;
    list-style-type: none;
    margin: 0;
    padding: 0;
 }
 .nav--secondary a svg {
    fill: var(--color-title);
    opacity: .3;
    width: 1.25rem;
    height: 1.25rem;
    vertical-align: middle;
    transition: var(--transition);
 }
 .nav--secondary a:hover svg {
    opacity: 1;
    fill: white;
 }
 .nav--secondary .iconBoxed {
    width: 2.5rem;
    height: 2.5rem;
    transition: var(--transition);
    border: var(--border-width) solid transparent;
 }
 .nav--secondary .iconBoxed:hover {
    background: var(--color-primary);
    opacity: 1;
    border: var(--border-glow);
 }
 /* Popup */
 .popup {
     position: absolute;
     transform: translate(-50%,-50%);
     left: 50%;
     top: 50%;
     z-index: 101;
     display: none;
     background: var(--color-bg-500);
     padding: var(--spacing-grid);
     border-radius: var(--border-radius);
     border: var(--border);
     overflow: hidden;
     text-align: center;
 }
 .popupBack {
    position: absolute;
    top: 0;
    left: 0;
    background: black;
    opacity: .6;
    width: 100%;
    height: 100%;
    z-index: 100;
    display: none;
 }
 .popup h2 {
    display: block;
    padding: var(--spacing-s);
    background: var(--color-bg-900);
    border-radius: var(--border-radius);
 }
 .popup button {
    display: inline-block;
    margin: var(--spacing-grid) auto 0 auto;
 }
 .popup__logoBackground {
    display: block;
    height: 150%;
    position: absolute;
    transform: translate(-50%, -50%);
    top: 50%;
    left: 50%;
    filter: grayscale(100%);
    z-index: -1;
    opacity: .2;
 }
 @media only screen and (min-width: 800px) {
     .nav {
         display: flex !important;
         width: 100% !important;
         opacity: 1;
         gap: var(--spacing-l);
         align-items: center;
         position: initial;
         height: auto;
         overflow-y: visible;
     }
     .nav--overflow {
         justify-content: space-between;
         gap: initial;
     }
     .nav > div {
         margin-left: auto;
         text-align: right;
         display: flex;
         justify-content: flex-end;
         align-items: center;
     }
     .nav--overflow > div {
         margin-left: 0;
     }
     .header__closeMobileNav {
         display: none;
     }
 }
 @media only screen and (max-width: 800px) {
     .header__logoWrapper {
         padding: 0;
     }
     .header__logoWrapper .container {
         padding: 0;
         grid-template-columns: repeat(2, 1fr);
     }
     .header__server {order: 3;}
     .header__logo {order: 1;}
     .header__discord {order: 4;}
     .header__mobileMenu {order: 2;}
     
     .header__server h2, 
     .header__server p, 
     .header__discord h2, 
     .header__discord p, 
     .header__logoBlurred,
     .header__socialWrapper {
         display: none;
     }
     .header__mobileMenu {
         display: flex;
         justify-self: flex-end;
         margin-right: 1rem;
     }
     .header__discord, 
     .header__server {
         display: block;
     }
 
     .header__logo {
         width: 6rem;
         margin: 0;
     }
     .header__logo img {
         width: 6rem;
         position: initial;
         margin: .5rem;
     }
     .header__logoWrapper .iconBoxed {
         display: block;
         width: auto;
         height: auto;
         border-radius: 0;
         border: var(--border-glow);
         padding: var(--spacing-s) 0;
     }
     .header__logoWrapper .iconBoxed svg {
         width: 2rem;
         height: 2rem;
         opacity: .35;
     }
     .header__logoWrapper .iconBoxed svg path {
         fill: black;
     }
     .header__mobileNav {
         background: var(--color-bg-500);
         border: var(--border);
         z-index: 100;
     }
     .header__mobileNav .iconBoxed {
         margin: 1rem;
     }
     .header__cart {
         width: 100%;
     }
     .header__cart .cart__info {
         padding: var(--spacing-grid);
     }
     .header__navWrapper {
         position: relative;
         z-index: 99;
     }
     .header__navWrapper, .header__navWrapper .container {
         padding: 0;
     }
     .nav .iconBoxed {
         margin: var(--spacing-grid);
         color: var(--color-title);
     }
     .nav {
         background: var(--color-bg-500);
         border: var(--border);
     }
     .nav > div {
         margin: 1.25rem;
     }
     .nav li {
         border-bottom: var(--border);
     }
     .nav li:first-of-type {
         border-top: var(--border);
     }
     .nav li a {
         display: block;
         padding: 1.25rem;
     }
     .nav .dropdown li {
         border: none;
     }
     .nav .dropdown li a {
         font-size: 1.25rem;
         padding: var(--spacing-s) var(--spacing-grid);
     }
     .nav .dropdownMenu {
         left: var(--spacing-grid);
         right: var(--spacing-grid);
     }
     .popup {
         min-width: initial;
         width: calc(100% - 2 * var(--spacing-s));
         transform: translate(-50%);
         left: 50%;
     }
 }
 @media only screen and (min-width: 1200px) {
     .header__externalLink * {transition: var(--transition);}
     .header__externalLink:hover .iconBoxed {
         transform: scale(.975);
     }
     .header__externalLink:hover h2 {
         margin-left: .5rem;
         margin-right: .5rem;
     }
     .header__externalLink:hover p {
         margin-left: .75rem;
         margin-right: .75rem;
     }
     #serverCount, #discordCount {
         font-family: var(--font-family-title);
         font-style: italic;
         color: var(--color-title);
         background: var(--color-bg-700);
         border-radius: 1rem;
         padding: .1rem .5rem;
         line-height: .5rem;
         border: var(--border);
     }
 }
 /************************
 BASKET DETAILS
 ************************/
 .basket {
     background: var(--color-bg-500);
     border-left: var(--border);
 }
 .basket__cart {
     display: grid;
     grid-template-columns: 1fr 6rem;
     background: var(--color-primary);
     border: var(--border-glow);
     border-radius: var(--border-radius);
     box-sizing: border-box;
     margin: var(--spacing-grid);
 }
 .basket__cart h2  {
     padding: 0 0 var(--spacing-xs) var(--spacing-grid);
 }
 .basket__cart p {
     color: rgba(0,0,0,.35);
     padding: 0 0 var(--spacing-s) var(--spacing-grid);
 }
 .basket__cart .cart__info {
     padding: var(--spacing-grid) 0;
 }
 .basket__cart .cart__player {
     position: relative;
 }
 .basket__cart .cart__player img {
     position: absolute;
     right: -20px;
     top: -20px;
     height: calc(100% + 20px);
     width: 100%;
     object-fit: cover;
     object-position: top;
 }
 .basket__buttons {
     display: grid;
     grid-template-columns: 1fr auto auto;
     gap: var(--spacing-s);
     margin: var(--spacing-grid);
     margin-bottom: 0;
 }
 .basket__items {
     display: grid;
     gap: var(--spacing-grid);
     margin: var(--spacing-grid);
     margin-top: 0;
 }
 .basket__total {
     border-top: var(--border);
     padding: var(--spacing-grid);
     padding-right: 0;
     display: flex;
     align-items: center;
     justify-content: space-between;
 }
 .basket__total h3 {
     color: var(--color-primary);
     font-size: 1rem;
 }
 .basket__total .btn {
     border-top-right-radius: 0;
     border-bottom-right-radius: 0;
     transition: var(--transition);
     color: var(--color-title);
 }
 .basket__total .btn:hover {
     padding-right: 2.5rem;
 }
 @media only screen and (max-width: 800px) {
     .basket__cart {
         grid-template-columns: 1fr;
     }
     .basket__cart .cart__player {
         display: none;
     }
 }
 /************************
 CATEGORY & PACKAGES
 ************************/
 .category {
     display: grid;
     gap: var(--spacing-grid);
 }
 @media only screen and (min-width: 800px) {
     .category--images {
         grid-template-columns: repeat(3, 1fr);
     }
 }
 .package {
     border: var(--border);
     border-radius: var(--border-radius);
     background: var(--color-bg-900);
     padding: var(--spacing-grid) 0;
     display: flex;
     justify-content: space-between;
     align-items: center;
     position: relative;
 }
 .category--images .package {
     display: block;
     padding: 0;
 }
 .package h3 {
     font-size: 1rem;
     padding: 0 0 var(--spacing-xs) var(--spacing-grid);
 }
 .package__tags {
     display: flex;
     align-items: center;
 }
 .package__tags * {
     margin-right: var(--spacing-xs);
 }
 .package__tags p.price--discounted {
     margin-bottom: 0;
     margin-left: .15rem;
     font-size: 1rem;
 }
 .package__buttons {
     padding-right: var(--spacing-grid);
     display: flex;
     gap: var(--spacing-xs);
 }
 .package__buttons span {
     display: none;
 }
 .package__infoModal {
     background: var(--color-bg-700);
     border: var(--border);
     color: var(--color-title);
 }
 .package__remove, .package__add {
     color: var(--color-title);
     transition: var(--transition);
     border: var(--border-width) solid transparent;
 }
 .package__remove:hover, .package__add:hover {
     border: var(--border-glow);
 }
 .package__remove:hover, .package__remove:focus, .package__add:hover, .package__add:focus, .package__infoModal:hover, .package__infoModal:focus {
     color: var(--color-title);
     text-decoration: none;
 }
 .package__remove {
     background: var(--color-red);
 }
 .package__add {
     background: var(--color-green);
 }
 .package input {
     width: calc(3.25rem + 1ch);
     text-align: center;
     font-family: var(--font-family-title);
     text-transform: uppercase;
 }
 .package__image {
     position: relative;
     z-index: 1;
     padding: var(--spacing-grid) 0;
 }
 .package__image a {
     display: flex;
     justify-content: center;
     align-items: center;
 }
 .package__image img {
    display: inline-block;
    max-width: 90%;
    max-height: 30%;
    transition: var(--transition);
    border-radius: 5px;
}
 .package__image img:hover {
     transform: scale(.975);
 }
 .package__image::after {
  background: #b73737 !important;
  border-top: none !important;
}
 .category--images .package > span.tag--danger {
     position: absolute;
     top: var(--spacing-s);
     right: 0;
     z-index: 2;
     pointer-events: none;
 }
 .category--images .package__info {
     background: var(--color-bg-500);
     border-bottom: var(--border);
     padding: var(--spacing-grid) var(--spacing-s);
     padding-top: 0;
     display: grid;
     grid-template-columns: 1fr auto;
     align-items: center;
 }
 .category--images .package__info .price--discounted {
     font-size: .9rem;
 }
 .category--images .package__info h3 {
     text-align: right;
     color: var(--color-text);
 }
 .category--images .package__info h2, .category--images .package__info h3 {
     font-size: 1rem;
     padding: 0;
     margin: 0;
 }
 .category--images .package__buttons {
     padding: var(--spacing-s);
     justify-content: center;
 }
 @media only screen and (max-width: 800px) {
     .category:not(.category--images) .package,
     .basket .package,
     .review .package {
         display: grid;
         grid-template-columns: 1fr;
     }
     .category:not(.category--images) .package__info,
     .basket .package__info,
     .review .package__info {
         padding-bottom: var(--spacing-grid);
     }
     .category:not(.category--images) .package__buttons,
     .basket .package__buttons,
     .review .package__buttons {
         padding: var(--spacing-grid);
         padding-bottom: 0;
         border-top: var(--border);
         display: grid;
         grid-template-columns: auto 1fr auto auto;
         align-items: center;
         justify-content: center;
     }
     .category:not(.category--images) .package__buttons.package__buttons--outBasket {
         display: flex;
         gap: var(--spacing-s);
     }
     .category:not(.category--images) .package__buttons input,
     .basket .package__buttons input,
     .review .package__buttons input {
         background: transparent;
         padding: 0;
         text-align: left;
         border: none;
         width: auto !important;
         min-width: 0;
         pointer-events: none;
     }
     .category:not(.category--images) .package__buttons span,
     .basket .package__buttons span,
     .review .package__buttons span {
         display: block;
         font-family: var(--font-family-title);
         font-style: italic;
         color: var(--color-title);
         text-transform: uppercase;
     }
     .basket .package__infoModal, .review .package__infoModal {display: none;}
     .category:not(.category--images) .package__quantity, .basket .package__quantity, .review .package__quantity {order: 1;}
     .category:not(.category--images) .package__remove, .basket .package__remove, .review .package__remove {order: 2;}
     .category:not(.category--images) .package__add, .basket .package__add, .review .package__add {order: 3;}
 }
 
 /************************
 FOOTER
 ************************/
 footer h3 {
     font-size: 1rem;
     margin-bottom: var(--spacing-xs);
 }
 footer p {
     color: rgba(255,255,255,.4);
 }
 footer a {
     color: rgba(255,255,255,.6);
     transition: var(--transition);
 }
 footer a:hover {
     color: var(--color-text);
 }
 @media only screen and (min-width: 800px) {
     footer {
         padding: var(--spacing-grid) 0;
     }
     footer .container {
         display: flex;
         align-items: center;
         justify-content: space-between;
     }
     footer .container div:last-child {
         text-align: right;
     }
 }
 @media only screen and (max-width: 800px) {
     footer .container div {
         margin: 0 calc(-1 * var(--spacing-s));
         padding: var(--spacing-grid) var(--spacing-s);
     }
     footer .container div:first-child {
         border-bottom: var(--border);
     }
 }
 /************************
 BODY
 ************************/
 .body {
     display: flex;
     flex-direction: row;
     gap: 32px;
     align-items: flex-start;
 }
 .sidebar {
     width: 320px;
     min-width: 240px;
     max-width: 350px;
     flex-shrink: 0;
 }
 .content {
     flex: 1 1 0%;
     min-width: 0;
 }
 @media (max-width: 900px) {
     .body {
         flex-direction: column;
         gap: 0;
     }
     .sidebar {
         width: 100%;
         max-width: 100%;
     }
 }
 
 /************************
 MODULES
 ************************/
 .module {
     background: var(--color-bg-700);
     border: var(--border);
     border-radius: var(--border-radius);
 }
 .module__heading {
     display: flex;
     align-items: center;
     padding: var(--spacing-s);
     padding-bottom: 0;
     color: var(--color-title);
     font-size: 1.1rem;
 }
 .module__heading i {
     margin-right: var(--spacing-s);
 }
 .module__heading h2 {
     font-size: 1.25rem;
 }
 .module__body {
     padding: var(--spacing-s);
 }
 /* Giftcard */
 .module form {
     text-align: center;
 }
 .module form button {
     margin-top: var(--spacing-s);
 }
 .module input {
     width: 100%;
 }
 .module input[name="card_number"] {
     font-family: var(--font-family-title);
     text-transform: uppercase;
     text-align: center;
 }
 .module input[name="card_number"]::placeholder {
     text-align: center;
     text-transform: uppercase;
     font-style: italic;
 }
 .module .form__submit {
     display: flex;
     justify-content: center;
     width: 100%;
 }
 /* Payment Goal */
 .module .progress {
     display: block;
     position: relative;
     background: var(--color-bg-900);
     border: var(--border);
     border-radius: var(--border-radius);
     height: 3rem;
     margin: 0;
 }
 .module .progress__bar {
     display: inline-block;
     height: 100%;
     background: var(--color-primary);
     border-radius: var(--border-radius);
     box-shadow: inset 0px 0px 0px var(--border-width) rgba(255, 255, 255, 0.35);
     -webkit-box-shadow: inset 0px 0px 0px var(--border-width) rgba(255, 255, 255, 0.35);
 }
 .module .progress h3 {
     font-size: 1rem;
     position: absolute;
     transform: translateY(-50%);
     top: 50%;
     right: var(--spacing-grid);
 }
 /* Top Donator */
 .module--topdonator {
     background: var(--color-accent);
     border: var(--border-glow);
     color: rgba(0,0,0,.4);
     display: grid;
     grid-template-columns: 5.5rem 1fr;
     gap: var(--spacing-s);
     position: relative;
 }
 .module--topdonator i {
     font-size: 1.1rem;
     color: rgba(0,0,0,.4);
     margin-right: var(--spacing-xs);
 }
 .module--topdonator h2 {
     font-size: 1.25rem;
     color: var(--color-title);
     margin-bottom: var(--spacing-xs);
 }
 .module--topdonator .module__avatar {
     position: relative;
     height: 100%;
 }
 .module--topdonator .module__avatar img {
     object-fit: cover;
     object-position: top;
     width: calc(100% - var(--spacing-s));
     height: calc(var(--spacing-s) + 100%);
     position: absolute;
     top: calc(-1 * var(--spacing-s));
     left: var(--spacing-s);
 }
 .module--topdonator .module__body {
     padding-left: 0;
 }
 /* Recent Payments */
 .module--payments ul {
     list-style-type: none;
     color: var(--color-title);
     display: grid;
     grid-template-columns: repeat(6, 1fr);
     gap: var(--spacing-xs);
 }
 .module--payments ul img {
     width: 100%;
     height: auto;
     border-radius: var(--border-radius);
 }
 .module--payments li {
     position: relative;
     display: block;
 }
 .module--payments li:hover small {
     display: inline-block;
 }
 .module--payments li:hover img {
     -webkit-filter: grayscale(100%); /* Safari 6.0 - 9.0 */
     filter: grayscale(100%);
 }
 .module--payments ul small {
    font-family: var(--font-family-title);
     font-size: .8rem;
     background: rgba(0,0,0,.5);
     border-radius: 2rem;
     display: none;
     transform: translate(-50%, -50%);
     position: absolute;
     top: -1rem;
     left: 50%;
     padding: 0 var(--spacing-xs);
 }
 /* Featured Package */
 .module--featured {
     display: flex;
     justify-content: space-between;
     padding: var(--spacing-grid) 0;
 }
 .module--featured h2 {
     font-size: 1rem;
     padding-left: var(--spacing-grid);
     margin-bottom: var(--spacing-xs);
 }
 .module--featured div > div {
     display: flex;
     align-items: center;
 }
 .module--featured .price--discounted {
     margin-left: var(--spacing-s);
     font-size: 1rem;
 }
 .module--featured img {
     max-width: 3.5rem;
     max-height: 3.5rem;
     margin-right: var(--spacing-s);
 }
 /* Community Goal */
 .module--communitygoal p {
     margin-bottom: var(--spacing-s);
 }
 .module--communitygoal .module__body > h3 {
     font-size: 1rem;
     margin-top: var(--spacing-s);
 }
 /* Server Status */
 .module--serverstatus h3 {
     font-size: 1rem;
     height: 3rem;
     display: flex;
     align-items: center;
     justify-content: center;
     background: var(--color-bg-900);
     border-radius: var(--border-radius);
     border: var(--border);
 }
 .module--serverstatus p {
     margin-top: var(--spacing-s);
 }
 .module--serverstatus .module__body i {
     color: var(--color-title);
     background: var(--color-bg-700);
     border-radius: 1rem;
     padding: 0.1rem 0.5rem;
     line-height: 1.25rem;
     border: var(--border);
     margin-right: var(--spacing-xs);
 }
 .module--serverstatus .module__heading div {
     width: .8rem;
     height: .8rem;
     background: var(--color-green);
     border-radius: 1rem;
     border: var(--border-glow);
     margin-left: auto;
 }
 
 /************************
 PANELS
 ************************/
 .panel {
     display: block;
     background: var(--color-bg-700);
     border: var(--border);
     border-radius: var(--border-radius);
     position: relative;
     padding: var(--spacing-grid);
     overflow: hidden;
 }
 .panel__heading {
     padding-bottom: var(--spacing-grid);
 }
 .panel__description {
     margin: 0 calc(-1 * var(--spacing-grid));
     margin-bottom: var(--spacing-grid);
     padding: 0 var(--spacing-grid);
     border-bottom: var(--border);
 }
 .panel__body .panel__description *:last-child {
     padding-bottom: var(--spacing-grid);
 }
 .panel__footer {
     margin: 0 calc(-1 * var(--spacing-grid));
     padding: var(--spacing-grid);
     border-top: var(--border);
 }
 .markup__body img {
    display: block;
    width: 100%;
    height: auto;
    border-radius: 12px;
 }
 .markup__body > h2, .markup__body > h3, .markup__body > h4, .markup__body > h5 {
    padding: 1em 0 1em 0; /* Padding in order to prevent margin overlapping! */
 }
 .markup__body p, .markup__body ul, .markup__body ol {
    padding-bottom: var(--spacing-markup); /* Padding in order to prevent margin overlapping! */
 }
 .markup__body strong, .markup__body b {
     color: var(--color-title);
 }
 .markup__body ul {
    margin: .35em 0 1em;
    padding: 0;
 }
 .markup__body ul li {
    list-style: none;
    position: relative;
    padding: 0 0 0 1.5em;
 }
 .markup__body ul li::before {
    content: "";
    position: absolute;
    left: 0;
    top: .5em;
    height: .35em;
    width: .35em;
    border: var(--border);
    border-color: var(--color-primary);
    border-width: .15em .15em 0 0;
    transform: rotate(45deg);
 }
 .markup__body ol {
    counter-reset: ol-counter;
    list-style-type: none;
 }
 .markup__body ol li {
    counter-increment: ol-counter;
    position: relative;
    padding: 0 0 0 1.5em;
 }
 .markup__body ol li::before {
    content: counter(ol-counter) ". ";
    position: absolute;
    left: 0;
    font-family: var(--font-family-title);
    font-size: 1rem;
    font-weight: bold;
    color: var(--color-title);
 }
 .markup__body hr {
    border: none;
    height: 1px;
    background: var(--color-border);
    margin: var(--spacing-markup) 0 calc(2*var(--spacing-markup)) 0;
 }
 .markup__body p:last-child,
 .markup__body ul:last-child,
 .markup__body ol:last-child {
    padding-bottom: 0;
 }
 .markup__body table {
     border: var(--border);
     border-radius: var(--border-radius);
     border-collapse: initial;
 }
 .markup__body table > thead > tr > th {
     color: var(--color-primary);
     font-family: var(--font-family-title);
     text-transform: uppercase;
 }
 .markup__body table > thead > tr > th, 
 .markup__body table > tbody > tr > th, 
 .markup__body table > tfoot > tr > th, 
 .markup__body table > thead > tr > td, 
 .markup__body table > tbody > tr > td, 
 .markup__body table > tfoot > tr > td {
     border: 0;
     border-top: var(--border);
     border-right: var(--border);
     padding: var(--spacing-s);
 }
 .markup__body table > thead > tr > th:last-child, 
 .markup__body table > tbody > tr > th:last-child, 
 .markup__body table > tfoot > tr > th:last-child, 
 .markup__body table > thead > tr > td:last-child, 
 .markup__body table > tbody > tr > td:last-child, 
 .markup__body table > tfoot > tr > td:last-child {
     border-right: 0;
 } 
 .markup__body table *:first-child > tr > th {
     border-top: 0;
 }
 /* Login Page */
 .username {
     display: grid;
     gap: var(--spacing-s);
     text-align: center;
 }
 @media only screen and (min-width: 800px) {
     .username {
         grid-template-columns: 1fr auto;
     }
 }
 @media only screen and (max-width: 800px) {
     .username button {
         justify-content: center;
     }
 }
 
 /************************
 MODAL & POPUP
 ************************/
 .modal {
     padding: var(--spacing-l) var(--spacing-s) 0 var(--spacing-s);
 }
 .modalWrapper {
     background: var(--color-bg-500);
     border-radius: var(--border-radius);
     border: var(--border);
     margin: 0 auto;
 }
 .modal__header {
     display: flex;
     justify-content: space-between;
     align-items: center;
     padding: var(--spacing-s);
     border-bottom: var(--border);
 }
 .modal__header h2, .modal__footer h3 {
     font-size: 1.25rem;
 }
 .modal__body {
     padding: var(--spacing-s);
 }
 .modal__footer {
     padding: var(--spacing-s);
     border-top: var(--border);
     background: var(--color-bg-900);
     border-radius: 0 0 var(--border-radius) var(--border-radius);
 }
 .modal__price {
     display: flex;
     justify-content: space-between;
     align-items: center;
 }
 .modal__buttons {
     display: flex;
 }
 .modal__buttons .btn--gift {
     margin-right: var(--spacing-s);
 }
 .modal__gift form {
     display: grid;
     gap: var(--spacing-s);
     padding-top: var(--spacing-s);
 }
 @media only screen and (min-width: 800px) {
     .modal {
         padding: var(--spacing-l) 0;
     }
     .modalWrapper {
         width: 600px;
     }
     .modal__gift form {
         grid-template-columns: 1fr auto;
     }
 }
 @media only screen and (max-width: 800px) {
     .modal__gift .btn {
         justify-content: center;
     }
 }
 /************************
 CHECKOUT
 ************************/
 .body--checkout .panel {
     padding-bottom: 0;
 }
 .body--checkout .panel__heading h2 i {
     margin-right: var(--spacing-s);
     font-size: .9em;
 }
 .body--checkout .panel__body p {
     padding-bottom: var(--spacing-grid);
 }
 .review {
     display: grid;
     gap: var(--spacing-grid);
     margin-bottom: var(--spacing-grid);
 }
 .panel__heading--coupons {
     margin: 0 calc(-1 * var(--spacing-grid));
     padding: var(--spacing-grid);
     border-top: var(--border);
     background: var(--color-bg-500);
 }
 .coupons {
     margin: 0 calc(-1 * var(--spacing-grid));
     padding: var(--spacing-grid);
     padding-top: 0;
     background: var(--color-bg-500);
 }
 .coupons form {
     display: grid;
     grid-template-columns: 1fr auto;
     gap: var(--spacing-s);
 }
 .coupons input {
     font-family: var(--font-family-title);
 }
 .coupons input::placeholder {
     font-family: var(--font-family-title);
     font-style: italic;
     text-transform: uppercase;
 }
 .redeemed {
     border-top: var(--border);
     padding: var(--spacing-grid);
     margin: 0 calc(-1 * var(--spacing-grid));
 }
 .coupon {
     display: flex;
     align-items: center;
 }
 .panel__body .coupon a {
     font-size: .9rem;
     color: var(--color-red);
     display: flex;
     align-items: center;
     justify-content: center;
     border: var(--border-width) solid transparent;
     width: 1.25rem;
     height: 1.25rem;
     border-radius: 1.25rem;
     transition: var(--transition);
 }
 .panel__body .coupon a:hover {
     background: var(--color-red);
     border: var(--border-glow);
     color: var(--color-title);
 }
 .panel__body .coupon p {
     margin: 0;
     margin-right: var(--spacing-s);
     padding: 0;
     color: var(--color-text);
     font-size: 1rem;
 }
 .body--checkout .panel__footer {
     padding-right: 0;
 }
 form.checkout {
     padding: 0;
     border: 0;
 }
 /************************
 OPTIONS
 ************************/
 .panel--options input:not(.btn), .panel--options select {
     width: 100%;
     background: var(--color-bg-900);
 }
 .panel--options .panel__buttons {
     display: flex;
     justify-content: space-between;
     width: 100%;
     padding-top: var(--spacing-grid);
 }
 .panel--options .panel__buttons input {
     width: auto;
 }
 .panel--options #customPrice {
     display: block;
     width: 100%;
     position: relative;
 }
 .panel--options #customPrice input {
     font-family: var(--font-family-title);
     text-transform: uppercase;
 }
 .panel--options #customPrice span {
     font-size: 1rem;
     position: absolute;
     right: var(--spacing-grid);
     top: 50%;
     transform: translate(-50%, -50%);
 }
 
 /************************
 KEYFRAMES
 ************************/
 @keyframes blurGlow {
    0% {
       opacity: .1;
    }
    50% {
       opacity: .2;
    }
    0% {
       opacity: .1;
    }
 }
 @keyframes alertProgress {
     from { width: 0; }
     to { width: 100%; }
 }
/* Custom Buttons */
.btn--add-cart {
  background-color: #3c9468; /* verde escuro tipo "dinheiro" */
  border: 1px solid #2c8c64;
  border-radius: 6px;
  padding: 6px 12px;
  font-size: 0.75rem;
  color: white;
  width: 170px;
  height: auto;
  text-align: center;
  cursor: pointer;
  margin: 0 auto;
}

.btn--details {
  background-color: #dee2e6; /* cinza claro */
  border: 1px solid #ced4da;
  border-radius: 6px;
  padding: 4px 8px;
  font-size: 0.75rem;
  color: #6c757d; /* texto cinza */
  width: 120px;
  height: auto;
  text-align: center;
  display: block;
  margin: 4px auto 0 auto;
  cursor: pointer;
}

<style>

</style>



<style>
.painel-categoria-novo {
    background: var(--color-bg-700);
    border: var(--border);
    border-radius: var(--border-radius);
    padding: var(--spacing-s);
    margin-bottom: var(--spacing-m);
    display: flex;
    flex-direction: column;
    align-items: flex-start;
    width: 100%;
    box-sizing: border-box;
    overflow: hidden;
}
.painel-categoria-titulo {
    display: flex;
    align-items: center;
    font-size: 0.95rem;
    color: var(--color-text);
    font-weight: 600;
    margin-bottom: var(--spacing-s);
    gap: var(--spacing-xs);
    letter-spacing: 0.3px;
}
.painel-categoria-icone {
    color: var(--color-primary);
    font-size: 1em;
    display: flex;
    align-items: center;
}
.categorias-lista-nova {
    display: flex;
    flex-direction: column;
    gap: 6px;
    width: 100%;
}
.card-categoria-nova {
    background: var(--color-bg-900);
    color: var(--color-text);
    font-size: 0.95rem;
    font-weight: 600;
    border-radius: var(--border-radius);
    border: var(--border);
    padding: 10px 12px;
    text-align: left;
    text-decoration: none;
    cursor: pointer;
    transition: var(--transition);
    outline: none;
    margin: 0;
    display: block;
    width: 100%;
    box-sizing: border-box;
    word-wrap: break-word;
    overflow-wrap: break-word;
}
.card-categoria-nova.active, .card-categoria-nova:focus {
    background: var(--color-primary);
    color: var(--color-title);
    border: var(--border-glow);
}
.card-categoria-nova:hover {
    background: var(--color-bg-500);
    color: var(--color-title);
    border: var(--border-hover);
}
@media (max-width: 900px) {
    .painel-categoria-novo {
        padding: 8px;
    }
    .card-categoria-nova {
        font-size: 0.9rem;
        padding: 8px 10px;
    }
}
</style>

<style>
#termos-compra {
    border: none !important;
}
</style>
<!-- SCRIPTS FINAIS PIX 2 MODAIS -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>
<script src="../ajax.googleapis.com/ajax/libs/jquery/1.11.0/jquery.min.js"></script>
<script>
// MODAL 1: Identificação do cliente
if (!document.getElementById('modal-identificacao')) {
    // ... (todo o código do modal-identificacao)
}
// MODAL 2: Checkout/Pagamento
if (!document.getElementById('modal-checkout')) {
    // ... (todo o código do modal-checkout)
}
// Intercepta o submit do formulário de compra para abrir o modal de identificação
$(document).on('submit', '.form-comprar-produto', function(e) {
    // ... (código do submit)
});
// Ao enviar o modal de identificação, abre o modal de checkout e faz o pagamento
if (document.getElementById('form-identificacao')) {
    // ... (código do submit do form-identificacao)
}
</script>
<!-- SCRIPTS FINAIS PIX 2 MODAIS -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js"></script>
<script>
// MODAL 1: Identificação do cliente
if (!document.getElementById('modal-identificacao')) {
    const modalIdent = document.createElement('div');
    modalIdent.id = 'modal-identificacao';
    modalIdent.style = 'display:none; position:fixed; z-index:99999; left:0; top:0; width:100vw; height:100vh; background:rgba(24,24,37,0.85); align-items:center; justify-content:center;';
    modalIdent.innerHTML = `
        <div style="background:#181825; border-radius:18px; padding:32px 24px; min-width:320px; max-width:95vw; box-shadow:0 8px 32px #0008; display:flex; flex-direction:column; align-items:center; position:relative;">
            <button onclick="document.getElementById('modal-identificacao').style.display='none'" style="position:absolute; top:12px; right:12px; background:none; border:none; color:#fff; font-size:1.5rem; cursor:pointer;">&times;</button>
            <h2 style='color:#9e6bff; font-size:1.3rem; margin-bottom:18px; text-align:center;'>Identificação do Cliente</h2>
            <form id='form-identificacao' style='display:flex; flex-direction:column; gap:10px; align-items:center; width:100%;'>
                <input type='text' name='nome' id='id-nome' placeholder='Nome completo' style='width:220px; padding:8px; border-radius:8px; border:1px solid #333; background:#232336; color:#fff;' required>
                <input type='text' name='cpf' id='id-cpf' placeholder='CPF' maxlength='14' style='width:220px; padding:8px; border-radius:8px; border:1px solid #333; background:#232336; color:#fff;' required>
                <input type='email' name='email' id='id-email' placeholder='E-mail' style='width:220px; padding:8px; border-radius:8px; border:1px solid #333; background:#232336; color:#fff;' required>
                <button type='submit' style='background:#9e6bff; color:#fff; border:none; border-radius:8px; padding:8px 18px; font-weight:bold; cursor:pointer; margin-bottom:8px;'>Continuar</button>
            </form>
            <div id='id-message' style='margin-top:10px; color:#bc73c5; font-size:1rem; display:none; text-align:center;'></div>
        </div>
    `;
    document.body.appendChild(modalIdent);
}

// MODAL 2: Checkout/Pagamento
if (!document.getElementById('modal-checkout')) {
    const modalCheckout = document.createElement('div');
    modalCheckout.id = 'modal-checkout';
    modalCheckout.style = 'display:none; position:fixed; z-index:99999; left:0; top:0; width:100vw; height:100vh; background:rgba(24,24,37,0.85); align-items:center; justify-content:center;';
    modalCheckout.innerHTML = `
        <div style="background:#181825; border-radius:18px; padding:32px 24px; min-width:320px; max-width:95vw; box-shadow:0 8px 32px #0008; display:flex; flex-direction:column; align-items:center; position:relative;">
            <button onclick="document.getElementById('modal-checkout').style.display='none'" style="position:absolute; top:12px; right:12px; background:none; border:none; color:#fff; font-size:1.5rem; cursor:pointer;">&times;</button>
            <h2 style='color:#9e6bff; font-size:1.3rem; margin-bottom:18px; text-align:center;'>Checkout do Pagamento</h2>
            <div id='checkout-resumo' style='color:#fff; font-size:1rem; margin-bottom:18px; text-align:left; width:100%; max-width:320px;'></div>
            <div id='checkout-loading' style='display:none; margin:18px 0; color:#9e6bff; font-size:1.1rem; text-align:center;'>
                <span class='loader' style='display:inline-block; width:24px; height:24px; border:3px solid #9e6bff; border-top:3px solid transparent; border-radius:50%; animation:spin 1s linear infinite; vertical-align:middle;'></span>
                <span style='margin-left:10px;'>Gerando pagamento...</span>
            </div>
            <div id='checkout-qrcode-area' style='display:none; flex-direction:column; align-items:center; width:100%;'>
                <div id='checkout-qrcode-img' style='margin-bottom:18px;'></div>
                <div id='checkout-qrcode-code' style='background:#232336; color:#fff; font-size:0.95rem; border-radius:8px; padding:10px 12px; word-break:break-all; margin-bottom:12px; text-align:center;'></div>
                <button id='checkout-copy-btn' style='background:#9e6bff; color:#fff; border:none; border-radius:8px; padding:8px 18px; font-weight:bold; cursor:pointer; margin-bottom:8px;'>Copiar código PIX</button>
                <div style='color:#bdbdbd; font-size:0.95rem; text-align:center;'>Abra seu app bancário, escolha PIX Copia e Cola ou escaneie o QRCode para pagar.</div>
            </div>
            <div id='checkout-message' style='margin-top:10px; color:#bc73c5; font-size:1rem; display:none; text-align:center;'></div>
        </div>
        <style>@keyframes spin{0%{transform:rotate(0deg);}100%{transform:rotate(360deg);}}</style>
    `;
    document.body.appendChild(modalCheckout);
}

// Intercepta o submit do formulário de compra para abrir o modal de identificação
$(document).on('submit', '.form-comprar-produto', function(e) {
    e.preventDefault();
    var form = $(this);
    var produto_id = form.find('input[name="produto_id"]').val();
    // Salva o produto_id para o próximo passo
    window._produto_id_checkout = produto_id;
    document.getElementById('modal-identificacao').style.display = 'flex';
    // Limpa campos
    document.getElementById('id-nome').value = '';
    document.getElementById('id-cpf').value = '';
    document.getElementById('id-email').value = '';
    document.getElementById('id-message').style.display = 'none';
});

// Ao enviar o modal de identificação, abre o modal de checkout e faz o pagamento
if (document.getElementById('form-identificacao')) {
    document.getElementById('form-identificacao').onsubmit = function(e) {
        e.preventDefault();
        var nome = document.getElementById('id-nome').value;
        var cpf = document.getElementById('id-cpf').value;
        var email = document.getElementById('id-email').value;
        var produto_id = window._produto_id_checkout;
        if (!nome || !cpf || !email) {
            document.getElementById('id-message').style.display = 'block';
            document.getElementById('id-message').textContent = 'Preencha todos os campos.';
            return;
        }
        document.getElementById('modal-identificacao').style.display = 'none';
        document.getElementById('modal-checkout').style.display = 'flex';
        document.getElementById('checkout-qrcode-area').style.display = 'none';
        document.getElementById('checkout-loading').style.display = 'block';
        document.getElementById('checkout-message').style.display = 'none';
        // Mostra resumo
        document.getElementById('checkout-resumo').innerHTML = `<b>Nome:</b> ${nome}<br><b>CPF:</b> ${cpf}<br><b>E-mail:</b> ${email}`;
        // Faz requisição para gerar pagamento
        var formData = new FormData();
        formData.append('produto_id', produto_id);
        formData.append('cpf', cpf);
        formData.append('email', email);
        formData.append('nome', nome);
        fetch('comprar.php', { method: 'POST', body: formData })
            .then(resp => resp.json())
            .then(resp => {
                document.getElementById('checkout-loading').style.display = 'none';
                if (resp.qrcode) {
                    document.getElementById('checkout-qrcode-area').style.display = 'flex';
                    document.getElementById('checkout-qrcode-img').innerHTML = '<div id="checkout-qrcode-canvas"></div>';
                    function gerarQRCode() {
                        if (typeof QRCode !== 'undefined') {
                            document.getElementById('checkout-qrcode-canvas').innerHTML = '';
                            new QRCode(document.getElementById('checkout-qrcode-canvas'), {
                                text: resp.qrcode,
                                width: 180,
                                height: 180
                            });
                        } else {
                            setTimeout(gerarQRCode, 100);
                        }
                    }
                    gerarQRCode();
                    document.getElementById('checkout-qrcode-code').textContent = resp.qrcode;
                    document.getElementById('checkout-copy-btn').onclick = function() {
                        navigator.clipboard.writeText(resp.qrcode);
                        this.textContent = 'Copiado!';
                        setTimeout(() => { this.textContent = 'Copiar código PIX'; }, 2000);
                    };
                } else {
                    document.getElementById('checkout-message').style.display = 'block';
                    document.getElementById('checkout-message').textContent = resp.message || 'Erro ao gerar pagamento PIX.';
                }
            })
            .catch(() => {
                document.getElementById('checkout-loading').style.display = 'none';
                document.getElementById('checkout-message').style.display = 'block';
                document.getElementById('checkout-message').textContent = 'Erro ao conectar com o serviço de pagamento.';
            });
    };
}
</script>

    </head>
    
    <body>
        <!-- WEBSITE HEADER --> 
        <header>
            <div class="header__socialWrapper">
                <div class="container">
                    <ul class="nav--secondary">
                       
                    </ul>

                </div>
            </div>

            
            <!--CODIGO PARA COPIAR O IP DO SERVIDOR-->
            <script>
                document.addEventListener("DOMContentLoaded", function() {
                    var serverText = document.getElementById("serverText");
                    
                    serverText.addEventListener("click", function() {
                        var ip = serverText.getAttribute("data-ip");
                        copyToClipboard(ip);
                    });
            
                    function copyToClipboard(text) {
                        var tempInput = document.createElement("input");
                        tempInput.value = text;
                        document.body.appendChild(tempInput);
                        tempInput.select();
                        document.execCommand("copy");
                        document.body.removeChild(tempInput);
                        showSuccess("Endereço IP copiado: " + text);
                    }
                });
            </script>
            
            <div class="header__logoWrapper">
                <div class="container">
                    <!-- Game Server -->
                    <button class="header__server header__externalLink" id="serverLink">
                        <div>
                            <h2 class="text--title" id="serverText" data-ip="ip.redephoenixrpg.online">clique aqui</h2>
                                                            <p>Entrar <span id='serverCount'>+50</span> Jogadores!</p>
                                                    </div>
                        <div class="iconBoxed">
                           <svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="24" height="24" viewBox="0 0 24 24"><defs><clipPath id="b"><rect width="24" height="24"/></clipPath></defs><g id="a" clip-path="url(#b)"><g transform="translate(0 2.905)"><g transform="translate(0)"><g transform="translate(0)"><path d="M9.719,17.073l-6.562-6.51c-0.27-0.268-0.504-0.567-0.696-0.888C1.385,7.89,1.67,5.613,3.155,4.14c0.864-0.856,2.012-1.329,3.233-1.329c1.924,0,3.115,1.12,3.612,1.752c0.499-0.634,1.689-1.752,3.612-1.752c1.221,0,2.369,0.472,3.233,1.329c1.484,1.473,1.771,3.75,0.693,5.537c-0.19,0.32-0.425,0.618-0.695,0.887l-6.562,6.51C10.125,17.229,9.875,17.229,9.719,17.073 M6.388,3.61C5.379,3.61,4.431,4,3.717,4.707C2.495,5.92,2.259,7.794,3.145,9.265c0.158,0.265,0.351,0.51,0.574,0.731L10,16.228l6.281-6.232c0.224-0.221,0.416-0.466,0.573-0.729c0.887-1.472,0.651-3.346-0.571-4.56C15.57,4,14.621,3.61,13.612,3.61c-1.43,0-2.639,0.786-3.268,1.863c-0.154,0.264-0.536,0.264-0.69,0C9.029,4.397,7.82,3.61,6.388,3.61" transform="translate(0)" fill="#fff"/></g></g></g></g></svg>
                        </div>
                    </button>
                    <!-- Logo -->
                                            <a href="index.php" class="header__logo"><img class="unselectable" src="image/logo.png"  /></a>
                                        <!-- Discord Server -->
                    <a href="https://discord.lodinghosting.com" class="header__discord header__externalLink" id="discordLink" target="_blank">
                        <div class="iconBoxed">
                           <svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="24" height="24" viewBox="0 0 24 24"><defs><clipPath id="b"><rect width="24" height="24"/></clipPath></defs><g id="a" clip-path="url(#b)"><g transform="translate(0 2.905)"><g transform="translate(0)"><g transform="translate(0)"><path d="M20.33,1.523A19.849,19.849,0,0,0,15.379,0a13.6,13.6,0,0,0-.634,1.289,18.439,18.439,0,0,0-5.5,0A13.661,13.661,0,0,0,8.615,0,19.989,19.989,0,0,0,3.66,1.527,20,20,0,0,0,.1,15.141h0A19.958,19.958,0,0,0,6.175,18.19a14.667,14.667,0,0,0,1.3-2.1,12.915,12.915,0,0,1-2.048-.978c.172-.125.34-.253.5-.378a14.265,14.265,0,0,0,12.142,0c.164.134.332.262.5.378a12.965,12.965,0,0,1-2.052.98,14.534,14.534,0,0,0,1.3,2.1A19.868,19.868,0,0,0,23.9,15.143h0A19.993,19.993,0,0,0,20.33,1.523ZM8.013,12.4A2.3,2.3,0,0,1,5.852,10,2.281,2.281,0,0,1,8.009,7.6,2.272,2.272,0,0,1,10.173,10,2.292,2.292,0,0,1,8.013,12.4Zm7.974,0a2.292,2.292,0,0,1-2.16-2.4,2.281,2.281,0,0,1,2.16-2.4A2.266,2.266,0,0,1,18.144,10,2.291,2.291,0,0,1,15.987,12.4Z" transform="translate(0)" fill="#fff"/></g></g></g></g></svg>
                        </div>
                        <div>
                           <h2 class="text--title">Discord</h2>
                                                           Juntar-se</span>
                                                    </div>
                    </a>
                                        <!-- Indicador de Login -->
                    <div class="header__userInfo" style="display: flex; align-items: center; gap: 10px; margin-right: 20px;">
                        <div style="text-align: center;">
                            <?php echo renderSkinImage($_SESSION['skin'], $_SESSION['username'], [
                                'style' => 'width: 48px; height: 48px; border-radius: 50%; border: 2px solid #bc73c5; object-fit: cover; object-position: top; background: #222; box-shadow: 0 2px 8px rgba(188, 115, 197, 0.3);'
                            ]); ?>
                        </div>
                        <div style="text-align: right;">
                            <span style="color: #9e6bff; font-weight: bold;">Olá, <?php echo htmlspecialchars($_SESSION['username']); ?>!</span>
                            <div style="font-size: 11px; color: #ccc;">
                                Level: <?php echo $_SESSION['level']; ?> | 
                                Moedas: <?php echo number_format($_SESSION['moedas']); ?> | 
                                VIP: <?php echo $_SESSION['vip'] > 0 ? 'Sim' : 'Não'; ?>
                            </div>
                        </div>
                        <a href="logout.php" class="btn btn--dark" style="padding: 8px 16px; font-size: 12px;">
                            <i class="fas fa-sign-out-alt"></i> Sair
                        </a>
                    </div>
                    
                    <!-- Mobile Menu -->
                    <button class="header__mobileMenu btn btn--dark" onclick="manageMenu('open', 'nav')">
                        <span class="text--title">MENU</span><i class="fas fa-bars"></i>
                     </button>
                </div>
            </div>
            
            <div class="header__navWrapper">
                <div class="container">
                    <ul class="nav menuWrapper" data-toggle="nav">
                        <button class="header__closeMobileNav iconBoxed iconBoxed--rounded btn--dark cursorAura cursorAura--dim" onclick="manageMenu('close', 'nav')">
                            <i class="fas fa-chevron-right"></i>
                        </button>
                        <li class=""><a href="index.php">PAGINA INICIAL</a></li>
                                                                                <li class="active"><a href="samp.php">SA:MP</a></li>
                                                                                                    <div>
                    </ul>
                </div>
            </div>
        </header>
        
        <!-- SHOPPING BASKET MODAL -->
        <div class="basket menuWrapper" data-toggle="basket">
            <div class="basket__buttons">
                <button class="basket__close iconBoxed iconBoxed--rounded btn--dark cursorAura cursorAura--dim" onclick="manageMenu('close', 'basket')">
                    <i class="fas fa-chevron-right"></i>
                </button>
                <button type="button" class="btn btn--dark cursorAura--dim dropdown" onclick="toggleDropdown('currency')">
                    BRL <i class="fa fa-caret-down"></i>
                    <ul class="dropdownMenu" data-toggle="currency">
                                                                                    <li >
                                  <a href="coins741e.html?currency=AUD">AUD</a>
                                </li>
                                <li class="active">
                                  <a href="coins3a16.html?currency=BRL">BRL</a>
                                </li>
                                                                                                                <li >
                                  <a href="coins06e8.html?currency=CAD">CAD</a>
                                </li>
                                                                                                                                                                    <li >
                                  <a href="coins8e83.html?currency=DKK">DKK</a>
                                </li>
                                                                                                                <li >
                                  <a href="coinsde9d.html?currency=BRL">BRL</a>
                                </li>
                                                                                                                                                                                                                                                                                                                                                                                                                                        <li >
                                  <a href="coins3dc6.html?currency=NOK">NOK</a>
                                </li>
                                                                                                                <li >
                                  <a href="coins8f22.html?currency=NZD">NZD</a>
                                </li>
                                                                                                                                                                    <li >
                                  <a href="coinsdc8f.html?currency=PLN">PLN</a>
                                </li>
                                                                                                                <li >
                                  <a href="coinsbfa2.html?currency=GBP">GBP</a>
                                </li>
                                                                                                                                                                    <li >
                                  <a href="coins5d1e.html?currency=SEK">SEK</a>
                                </li>
                                                                                                                                                                                                                                                                                                                                <li >
                                  <a href="coins0307.html?currency=USD">USD</a>
                                </li>
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            </ul>
                </button>
                <a href="checkout/logout.html" class="btn btn--dark cursorAura--dim btn--hideMobile">DÉCONNEXION</a>
                <a href="checkout/logout.html" class="btn btn--dark iconBoxed iconBoxed--rounded btn--showMobile"><i class="fas fa-sign-out-alt"></i></a>
            </div>
            <div class="basket__cart">
                <div class="cart__info">
                    <h2>Votre panier</h2>
                    <p>Panier vide</p>
                    <span class="tag tag--left tag--light"></span>
                </div>
                <!-- <div class="cart__player"><img src="https://assets.open.mp/assets/images/skins/1.png" class="unselectable"/></div> -->
            </div>
            <div class="basket__items">
                            </div>
            <div class="basket__total">
                <div>
                    <h3>Total</h3>
                    <h2>0.00 BRL</h2>
                </div>
                <a href="checkout/basket.html" class="btn btn--primary cursorAura">PAYMENT</a>
            </div>
        </div>
        
        
        <!-- WEBSITE MAIN CONTENT -->
        <main>
            <div class="container">
                <div class="notification"></div>
                <div class="body">
                    <div class="sidebar">
                        <!-- Painel de seleção de categoria estilizado -->
                        <div class="painel-categoria-novo">
                            <div class="painel-categoria-titulo">
                                <span class="painel-categoria-icone"><i class="fas fa-layer-group"></i></span>
                                <span>Selecione a categoria</span>
                            </div>
                            <div class="categorias-lista-nova">
                                <a href="coins.php" class="card-categoria-nova">Inicio</a>
                                <a href="samp.php" class="card-categoria-nova active">SA:MP</a>
                            </div>
                        </div>
                        <iframe src="https://discord.com/widget?id=1371356677885919252&theme=dark" width="350" height="500" allowtransparency="true" frameborder="0" sandbox="allow-popups allow-popups-to-escape-sandbox allow-same-origin allow-scripts"></iframe>
                    </div>
                    <div class="content">
                        <!-- Painel principal: termos ou produtos -->
                        <div class="panel" style="border: none;">
                            <div class="panel__heading">
                            </div>
                            <div class="panel__body">
                                <!-- Conteúdo SA:MP -->
                                <div id="samp-content" style="background: transparent; border-radius: 18px; padding: 10px 32px 36px 32px; margin-bottom: 32px; min-height: 600px; border: none; display: flex; flex-direction: column; align-items: center; justify-content: flex-start;">
                                    <h2 id="categorias-titulo" style="font-size: 1.5rem; color: #fff; margin-bottom: 18px; font-weight: bold; text-align: center; letter-spacing: 0.8px;"></h2>
                                    <div id="categorias-grid" style="display: grid; grid-template-columns: repeat(auto-fit, minmax(220px, 1fr)); gap: 24px; width: 100%; max-width: 900px; margin-top: 20px;">
                                        <!-- Box VIP'S -->
                                        <div class="categoria-box" style="background: linear-gradient(135deg, #1a1a26 0%, #242431 100%); border: 1px solid #32324a; border-radius: 12px; padding: 16px 12px 12px 12px; cursor: pointer; transition: all 0.3s ease; position: relative; overflow: hidden; min-height: 140px; display: flex; flex-direction: column; align-items: center; justify-content: flex-start;">
                                            <div style="position: absolute; top: 0; left: 0; right: 0; height: 4px; background: linear-gradient(90deg, #9e6bff, #9e6bff);"></div>
                                            <img src="image/vips.png" alt="VIP's" style="height:130px; margin-bottom: 10px; margin-top: 8px;"/>
                                            <div style="color: #bdbdbd; font-size: 0.9rem; font-weight: 500; text-align: center; margin-top: 2px;">Pacotes VIP</div>
                                        </div>
                                        <!-- Box SÓCIO -->
                                        <div class="categoria-box" style="background: linear-gradient(135deg, #1a1a26 0%, #242431 100%); border: 1px solid #32324a; border-radius: 12px; padding: 16px 12px 12px 12px; cursor: pointer; transition: all 0.3s ease; position: relative; overflow: hidden; min-height: 140px; display: flex; flex-direction: column; align-items: center; justify-content: flex-start;">
                                            <div style="position: absolute; top: 0; left: 0; right: 0; height: 4px; background: linear-gradient(90deg, #9e6bff, #9e6bff);"></div>
                                            <img src="image/sócio.png" alt="Sócio" style="height:130px; margin-bottom: 10px; margin-top: 8px;"/>
                                            <div style="color: #bdbdbd; font-size: 0.9rem; font-weight: 500; text-align: center; margin-top: 2px;">Sócios</div>
                                        </div>
                                        <!-- Box LOJA VIP -->
                                        <div class="categoria-box" style="background: linear-gradient(135deg, #1a1a26 0%, #242431 100%); border: 1px solid #32324a; border-radius: 12px; padding: 16px 12px 12px 12px; cursor: pointer; transition: all 0.3s ease; position: relative; overflow: hidden; min-height: 140px; display: flex; flex-direction: column; align-items: center; justify-content: flex-start;">
                                            <div style="position: absolute; top: 0; left: 0; right: 0; height: 4px; background: linear-gradient(90deg, #9e6bff, #9e6bff);"></div>
                                            <img src="image/lojavip.png" alt="Loja VIP" style="height:130px; margin-bottom: 10px; margin-top: 8px;"/>
                                            <div style="color: #bdbdbd; font-size: 0.9rem; font-weight: 500; text-align: center; margin-top: 2px;">Loja VIP</div>
                                        </div>
                                        <!-- Box ITENS DO MÊS -->
                                        <div class="categoria-box" style="background: linear-gradient(135deg, #1a1a26 0%, #242431 100%); border: 1px solid #32324a; border-radius: 12px; padding: 16px 12px 12px 12px; cursor: pointer; transition: all 0.3s ease; position: relative; overflow: hidden; min-height: 140px; display: flex; flex-direction: column; align-items: center; justify-content: flex-start;">
                                            <div style="position: absolute; top: 0; left: 0; right: 0; height: 4px; background: linear-gradient(90deg, #9e6bff, #9e6bff);"></div>
                                            <img src="image/itensdomes.png" alt="Itens do Mês" style="height:130px; margin-bottom: 10px; margin-top: 8px;"/>
                                            <div style="color: #bdbdbd; font-size: 0.9rem; font-weight: 500; text-align: center; margin-top: 2px;">Itens do Mês</div>
                                        </div>
                                        <!-- Box KM -->
                                        <div class="categoria-box" id="km-box" style="background: linear-gradient(135deg, #1a1a26 0%, #242431 100%); border: 1px solid #32324a; border-radius: 12px; padding: 16px 12px 12px 12px; cursor: pointer; transition: all 0.3s ease; position: relative; overflow: hidden; min-height: 140px; display: flex; flex-direction: column; align-items: center; justify-content: flex-start;">
                                            <div style="position: absolute; top: 0; left: 0; right: 0; height: 4px; background: linear-gradient(90deg, #9e6bff, #9e6bff);"></div>
                                            <img src="image/kms.png" alt="KM" style="height:130px; margin-bottom: 10px; margin-top: 8px;"/>
                                            <div style="color: #bdbdbd; font-size: 0.9rem; font-weight: 500; text-align: center; margin-top: 2px;">Moedas VIP</div>
                                        </div>
                                    </div>
                                    <div id="km-produto" style="display:none; width:100%; max-width:1200px; margin:0 auto 0 auto;">
                                        <div style="text-align: left; margin-bottom: 24px;">
                                            <h2 style="font-size: 2rem; color: #fff; font-weight: bold; margin-bottom: 8px; letter-spacing: 1px;">MOEDAS VIP</h2>
                                        </div>
                                        <div class="category category--images">
                                        <?php
                                        $produtos_km = array_filter($produtos, function($produto) {
                                            // Remove apenas o 10KM (10.000 Moedas VIP)
                                            if (
                                                (stripos($produto['nome'], '10KM') !== false || stripos($produto['nome'], '10.000') !== false)
                                                && (stripos($produto['nome'], 'KM') !== false || stripos($produto['nome'], 'Moedas VIP') !== false)
                                            ) {
                                                return false;
                                            }
                                            if (preg_match('/^10\s*KM/i', $produto['nome'])) {
                                                return false;
                                            }
                                            return stripos($produto['nome'], 'KM') !== false || stripos($produto['nome'], 'Moedas VIP') !== false;
                                        });
                                        if (count($produtos_km) > 0):
                                            foreach ($produtos_km as $produto): ?>
                                            <div class="package">
                                                <div class="package__image">
                                                    <a href="javascript:void(0);" data-remote="/package/<?php echo $produto['id']; ?>" class="toggle-modal">
                                                        <img src="image/<?php echo htmlspecialchars($produto['imagem'] ?? 'KMS.psd'); ?>?v=1752885525" />
                                                    </a>
                                                </div>
                                                <div class="package__info" style="text-align:center;">
                                                    <p style="margin-bottom: 4px; font-size: 1rem;">
                                                        <?php echo htmlspecialchars($produto['nome']); ?>
                                                    </p>
                                                    <div></div>
                                                    <h4 style="color: #3c9468; margin-top: 0;">R$<?php echo number_format($produto['preco'], 2, ',', '.'); ?></h4>
                                                </div>
                                                <div class="package__buttons" style="flex-direction: column; align-items: center;">
                                                    <a href="comprar.php?produto_id=<?php echo $produto['id']; ?>" class="btn btn--add-cart" style="display:block; margin-bottom:6px;">ADICIONAR AO CARRINHO</a>
                                                    <button class="btn btn--details" data-produto-id="<?php echo $produto['id']; ?>">Detalhes</button>
                                                </div>
                                            </div>
                                            <?php endforeach;
                                        else: ?>
                                            <div style="color: #fff; text-align: center;">Nenhum produto KM encontrado.</div>
                                        <?php endif; ?>
                                        </div>
                                    </div>
                                    <style>
                                    .categoria-box:hover {
                                        transform: translateY(-5px);
                                        border-color: #971aeb;
                                        box-shadow: 0 8px 25px rgba(151, 26, 235, 0.2);
                                    }
                                    @media (max-width: 768px) {
                                        .categoria-box {
                                            padding: 20px 8px;
                                        }
                                        .categoria-box > div:first-child {
                                            font-size: 1.3rem;
                                        }
                                        .category--images {
                                            grid-template-columns: 1fr !important;
                                        }
                                    }
                                    </style>
                                    <script>
                                    document.addEventListener('DOMContentLoaded', function() {
                                        document.getElementById('km-box').onclick = function() {
                                            document.getElementById('categorias-grid').style.display = 'none';
                                            document.getElementById('categorias-titulo').style.display = 'none';
                                            var kmProduto = document.getElementById('km-produto');
                                            kmProduto.style.display = 'block';
                                            kmProduto.style.marginTop = '0';
                                        };
                                    });
                                    </script>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </main>
        
                <!-- WEBSITE FOOTER -->
                <footer>
                    <div class="container">
                        <div>
                            <h3>&copy; Copyright Rede Phoenix <span id="copyrightYear">2025</span></h3>
                            <!-- <p>We are not affiliated with Mojang AB.</p> -->
                        </div>
                        <div>
                                                    <p>
                                </p>
                                               <p>Não afiliados a TakeTwo Interactive.</a></p>
                        </div>
                </footer>
        
        
        <!-- SCRIPTS -->
                <script src="../ajax.googleapis.com/ajax/libs/jquery/1.11.0/jquery.min.js"></script>  
        <script src="templates/209/js/bootstrap.min.js"></script>
        <script src="templates/209/js/skin.min.js"></script>
        <script src="templates/209/js/site.html"></script>
        <script>
            jQuery(function(){
                var countdowns = $(".countdown-to");
                countdowns.each(function(){
                   setInterval(function(ele) {
                       timeLeft = parseInt(ele.attr("data-countdown"));
                       if (timeLeft == 0) {
                           ele.html("Time Expired!");
                       } else {
                       timeLeft--;
                       ele.attr("data-countdown", timeLeft);
                      var days = Math.floor(timeLeft / (60 * 60 * 24));
                      var hours = Math.floor((timeLeft % (60 * 60 * 24)) / (60 * 60));
                      var minutes = Math.floor((timeLeft % (60 * 60)) / (60));
                      var seconds = Math.floor((timeLeft % 60));
                      ele.html(days + "d " + hours + "h " + minutes + "m " + seconds + "s");
                       }
                   }, 1000, jQuery(this));
                });
            });
        </script>
        <script>
            // FETCH AVATARS
            function fetchAvatar(ign, action) {
                fetch(`https://playerdb.co/api/player/minecraft/${ign}`).then(response => response.json()).then(data => {
                    let player_id = data.data.player.raw_id;
                    try {
                        // action(`https://assets.open.mp/assets/images/skins/${player_id}.png`);
                    } catch {
                        console.log(`Could not fetch skin from OpenMP (user: ${player_id})`);   
                    }
                }).catch(data => {
                    console.log(`Failed to retrieve user id, given its username (user: ${ign})`);
                });
            }
        
            // MENUS
            function manageMenu(action, name) {
                const toggle = [...document.querySelectorAll(".menuWrapper")].filter(i => i.dataset.toggle == name)[0];
                if (action == "open") {
                    toggle.classList.add("menuWrapper--open");
                } else {
                    toggle.classList.remove("menuWrapper--open");
                }
            }
            
            // DROPDOWNS
            function toggleDropdown(name) {
                const toggle = [...document.querySelectorAll(".dropdownMenu")].filter(i => i.dataset.toggle == name)[0];
                toggle.classList.toggle("dropdownMenu--open");
            }
            
            // CURSORAURA EFFECT
            /* NOTE: Doesn't register on modal buttons because those are only added to the DOM upon click. */
            const buttons = document.querySelectorAll(".cursorAura");
            buttons.forEach(button => button.addEventListener("mousemove", e => {
               const {x, y} = button.getBoundingClientRect();
               button.style.setProperty("--x", e.clientX - x);
               button.style.setProperty("--y", e.clientY - y);
            }));
            
            // FOOTER YEAR
            document.getElementById("copyrightYear").innerText = new Date().getFullYear();
            
            // PACKAGE QUANTITY HANDLER
            function subtractPackage(id) {
                let inputs = [...document.querySelectorAll(".package__quantity")].filter(i => i.name == `quantity[${id}]`);
                inputs.forEach(input => input.setAttribute('value', input.value-1));
                document.getElementById(`package--${id}`).submit();
            }
            
            // DYNAMIC PACKAGE QUANTITY INPUT WIDTH
            const inputs = document.querySelectorAll(".package__quantity");
            inputs.forEach(input => {
                input.style.width = `calc(${input.value.length}ch + 3.25rem)`;
                input.addEventListener("input", e => {
                    e.target.style.width = `calc(${e.target.value.length}ch + 3.25rem)`;
                });
            });
            
            
            // PLAYER COUNT
            try {
                fetch(`https://api.minetools.eu/ping/GTA.ALYNIARP.FR/`).then(res => res.json()).then(data => setServerCount(data.players.online));
            } catch { console.log("Unable to fetch server player count from API.") }
            try {
                fetch(`https://discordapp.com/api/guilds/1371356677885919252/embed.json`).then(res => res.json()).then(data => setDiscordCount(data.presence_count));
            } catch { console.log("Unable to fetch Discord player count from API.") }
            function setServerCount(count) {
                try {
                    document.getElementById("serverCount").innerHTML = "+50";
                } catch { console.log("Unable to set server player count.") }
            }
            function setDiscordCount(count) {
                try {
                    document.getElementById("discordCount").innerHTML = count;
                } catch { console.log("Unable to set Discord player count.") }
            }
    
            // SERVER COPY FUNCTIONALITY
            let serverBtn = document.getElementById("serverLink");
            let closePopupBtn = document.getElementById("closePopup");
            let popup = document.querySelector(".popup");
            let popupBack = document.querySelector(".popupBack");
            serverBtn.addEventListener("click", () => {
               popupDisplay(popup, popupBack, "block");
               copyTextToClipboard(document.getElementById("serverText").dataset.ip)
            });
            closePopupBtn.addEventListener("click", () => popupDisplay(popup, popupBack, "none"));
            
            function popupDisplay(pop, popBack, value) {
                pop.style.display = value;
                popBack.style.display = value;
            }
            
            function fallbackCopyTextToClipboard(text) {
                var textArea = document.createElement("textarea");
                textArea.value = text;
                textArea.style.top = "0";
                textArea.style.left = "0";
                textArea.style.position = "fixed";
                
                document.body.appendChild(textArea);
                textArea.focus();
                textArea.select();
                
                try {
                 var successful = document.execCommand('copy');
                 var msg = successful ? 'successful' : 'unsuccessful';
                 console.log('Fallback: Copying text command was ' + msg);
                } catch (err) {
                 console.error('Fallback: Oops, unable to copy', err);
                }
                document.body.removeChild(textArea);
            }
            function copyTextToClipboard(text) {
               if (!navigator.clipboard) {
                  fallbackCopyTextToClipboard(text);
                  return;
               }
               navigator.clipboard.writeText(text).then(function() {
                  console.log('Async: Copying to clipboard was successful!');
               }, function(err) {
                  console.error('Async: Could not copy text: ', err);
               });
            }
            
            // NAV CORRECTION ON HORIZONTAL OVERFLOW
            let nav = [...[...document.querySelector(".nav").children].filter(i => i.localName == "li")];
            if (nav[nav.length-2].offsetLeft + nav[nav.length-2].offsetWidth >= nav[nav.length-1].offsetLeft - 100) {
                document.querySelector(".nav").classList.add("nav--overflow");
            }
        </script>
        
        
        <!-- SPRITES -->
        <svg width="0" height="0" style="display: none;"> <symbol viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg" id="facebook"> <title>Facebook icon</title> <path d="M23.998 12c0-6.628-5.372-12-11.999-12C5.372 0 0 5.372 0 12c0 5.988 4.388 10.952 10.124 11.852v-8.384H7.078v-3.469h3.046V9.356c0-3.008 1.792-4.669 4.532-4.669 1.313 0 2.686.234 2.686.234v2.953H15.83c-1.49 0-1.955.925-1.955 1.874V12h3.328l-.532 3.469h-2.796v8.384c5.736-.9 10.124-5.864 10.124-11.853z"></path> </symbol> <symbol viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg" id="github"> <title>GitHub icon</title> <path d="M12 .297c-6.63 0-12 5.373-12 12 0 5.303 3.438 9.8 8.205 11.385.6.113.82-.258.82-.577 0-.285-.01-1.04-.015-2.04-3.338.724-4.042-1.61-4.042-1.61C4.422 18.07 3.633 17.7 3.633 17.7c-1.087-.744.084-.729.084-.729 1.205.084 1.838 1.236 1.838 1.236 1.07 1.835 2.809 1.305 3.495.998.108-.776.417-1.305.76-1.605-2.665-.3-5.466-1.332-5.466-5.93 0-1.31.465-2.38 1.235-3.22-.135-.303-.54-1.523.105-3.176 0 0 1.005-.322 3.3 1.23.96-.267 1.98-.399 3-.405 1.02.006 2.04.138 3 .405 2.28-1.552 3.285-1.23 3.285-1.23.645 1.653.24 2.873.12 3.176.765.84 1.23 1.91 1.23 3.22 0 4.61-2.805 5.625-5.475 5.92.42.36.81 1.096.81 2.22 0 1.606-.015 2.896-.015 3.286 0 .315.21.69.825.57C20.565 22.092 24 17.592 24 12.297c0-6.627-5.373-12-12-12"></path> </symbol> <symbol viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg" id="linkedin"> <title>Linkedin icon</title> <path d="M20.447 20.452h-3.554v-5.569c0-1.328-.027-3.037-1.852-3.037-1.853 0-2.136 1.445-2.136 2.939v5.667H9.351V9h3.414v1.561h.046c.477-.9 1.637-1.85 3.37-1.85 3.601 0 4.267 2.37 4.267 5.455v6.286zM5.337 7.433a2.062 2.062 0 0 1-2.063-2.065 2.064 2.064 0 1 1 2.063 2.065zm1.782 13.019H3.555V9h3.564v11.452zM22.225 0H1.771C.792 0 0 .774 0 1.729v20.542C0 23.227.792 24 1.771 24h20.451C23.2 24 24 23.227 24 22.271V1.729C24 .774 23.2 0 22.222 0h.003z"></path> </symbol> <symbol xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" id="mastodon"> <title>Mastodon icon</title> <path d="M23.193 7.879c0-5.206-3.411-6.732-3.411-6.732C18.062.357 15.108.025 12.041 0h-.076c-3.068.025-6.02.357-7.74 1.147 0 0-3.411 1.526-3.411 6.732 0 1.192-.023 2.618.015 4.129.124 5.092.934 10.109 5.641 11.355 2.17.574 4.034.695 5.535.612 2.722-.15 4.25-.972 4.25-.972l-.09-1.975s-1.945.613-4.129.539c-2.165-.074-4.449-.233-4.799-2.891a5.499 5.499 0 0 1-.048-.745s2.125.52 4.817.643c1.646.075 3.19-.097 4.758-.283 3.007-.359 5.625-2.212 5.954-3.905.517-2.665.475-6.507.475-6.507zm-4.024 6.709h-2.497V8.469c0-1.29-.543-1.944-1.628-1.944-1.2 0-1.802.776-1.802 2.312v3.349h-2.483v-3.35c0-1.536-.602-2.312-1.802-2.312-1.085 0-1.628.655-1.628 1.944v6.119H4.832V8.284c0-1.289.328-2.313.987-3.07.68-.758 1.569-1.146 2.674-1.146 1.278 0 2.246.491 2.886 1.474L12 6.585l.622-1.043c.64-.983 1.608-1.474 2.886-1.474 1.104 0 1.994.388 2.674 1.146.658.757.986 1.781.986 3.07v6.304z"></path> </symbol> <symbol viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg" id="instagram"> <title>Instagram icon</title> <path d="M12 0C8.74 0 8.333.015 7.053.072 5.775.132 4.905.333 4.14.63c-.789.306-1.459.717-2.126 1.384S.935 3.35.63 4.14C.333 4.905.131 5.775.072 7.053.012 8.333 0 8.74 0 12s.015 3.667.072 4.947c.06 1.277.261 2.148.558 2.913a5.885 5.885 0 0 0 1.384 2.126A5.868 5.868 0 0 0 4.14 23.37c.766.296 1.636.499 2.913.558C8.333 23.988 8.74 24 12 24s3.667-.015 4.947-.072c1.277-.06 2.148-.262 2.913-.558a5.898 5.898 0 0 0 2.126-1.384 5.86 5.86 0 0 0 1.384-2.126c.296-.765.499-1.636.558-2.913.06-1.28.072-1.687.072-4.947s-.015-3.667-.072-4.947c-.06-1.277-.262-2.149-.558-2.913a5.89 5.89 0 0 0-1.384-2.126A5.847 5.847 0 0 0 19.86.63c-.765-.297-1.636-.499-2.913-.558C15.667.012 15.26 0 12 0zm0 2.16c3.203 0 3.585.016 4.85.071 1.17.055 1.805.249 2.227.415.562.217.96.477 1.382.896.419.42.679.819.896 1.381.164.422.36 1.057.413 2.227.057 1.266.07 1.646.07 4.85s-.015 3.585-.074 4.85c-.061 1.17-.256 1.805-.421 2.227a3.81 3.81 0 0 1-.899 1.382 3.744 3.744 0 0 1-1.38.896c-.42.164-1.065.36-2.235.413-1.274.057-1.649.07-4.859.07-3.211 0-3.586-.015-4.859-.074-1.171-.061-1.816-.256-2.236-.421a3.716 3.716 0 0 1-1.379-.899 3.644 3.644 0 0 1-.9-1.38c-.165-.42-.359-1.065-.42-2.235-.045-1.26-.061-1.649-.061-4.844 0-3.196.016-3.586.061-4.861.061-1.17.255-1.814.42-2.234.21-.57.479-.96.9-1.381.419-.419.81-.689 1.379-.898.42-.166 1.051-.361 2.221-.421 1.275-.045 1.65-.06 4.859-.06l.045.03zm0 3.678a6.162 6.162 0 1 0 0 12.324 6.162 6.162 0 1 0 0-12.324zM12 16c-2.21 0-4-1.79-4-4s1.79-4 4-4 4 1.79 4 4-1.79 4-4 4zm7.846-10.405a1.441 1.441 0 0 1-2.88 0 1.44 1.44 0 0 1 2.88 0z"></path> </symbol> <symbol viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg" id="pinterest"> <title>Pinterest icon</title> <path d="M12.017 0C5.396 0 .029 5.367.029 11.987c0 5.079 3.158 9.417 7.618 11.162-.105-.949-.199-2.403.041-3.439.219-.937 1.406-5.957 1.406-5.957s-.359-.72-.359-1.781c0-1.663.967-2.911 2.168-2.911 1.024 0 1.518.769 1.518 1.688 0 1.029-.653 2.567-.992 3.992-.285 1.193.6 2.165 1.775 2.165 2.128 0 3.768-2.245 3.768-5.487 0-2.861-2.063-4.869-5.008-4.869-3.41 0-5.409 2.562-5.409 5.199 0 1.033.394 2.143.889 2.741.099.12.112.225.085.345-.09.375-.293 1.199-.334 1.363-.053.225-.172.271-.401.165-1.495-.69-2.433-2.878-2.433-4.646 0-3.776 2.748-7.252 7.92-7.252 4.158 0 7.392 2.967 7.392 6.923 0 4.135-2.607 7.462-6.233 7.462-1.214 0-2.354-.629-2.758-1.379l-.749 2.848c-.269 1.045-1.004 2.352-1.498 3.146 1.123.345 2.306.535 3.55.535 6.607 0 11.985-5.365 11.985-11.987C23.97 5.39 18.592.026 11.985.026L12.017 0z"></path> </symbol> <symbol xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" id="youtube"> <title>YouTube icon</title> <path d="M23.495 6.205a3.007 3.007 0 0 0-2.088-2.088c-1.87-.501-9.396-.501-9.396-.501s-7.507-.01-9.396.501A3.007 3.007 0 0 0 .527 6.205a31.247 31.247 0 0 0-.522 5.805 31.247 31.247 0 0 0 .522 5.783 3.007 3.007 0 0 0 2.088 2.088c1.868.502 9.396.502 9.396.502s7.506 0 9.396-.502a3.007 3.007 0 0 0 2.088-2.088 31.247 31.247 0 0 0 .5-5.783 31.247 31.247 0 0 0-.5-5.805zM9.609 15.601V8.408l6.264 3.602z"></path> </symbol> <symbol viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg" id="twitter"> <title>Twitter icon</title> <path d="M23.954 4.569a10 10 0 0 1-2.825.775 4.958 4.958 0 0 0 2.163-2.723c-.951.555-2.005.959-3.127 1.184a4.92 4.92 0 0 0-8.384 4.482C7.691 8.094 4.066 6.13 1.64 3.161a4.822 4.822 0 0 0-.666 2.475c0 1.71.87 3.213 2.188 4.096a4.904 4.904 0 0 1-2.228-.616v.061a4.923 4.923 0 0 0 3.946 4.827 4.996 4.996 0 0 1-2.212.085 4.937 4.937 0 0 0 4.604 3.417 9.868 9.868 0 0 1-6.102 2.105c-.39 0-.779-.023-1.17-.067a13.995 13.995 0 0 0 7.557 2.209c9.054 0 13.999-7.496 13.999-13.986 0-.209 0-.42-.015-.63a9.936 9.936 0 0 0 2.46-2.548l-.047-.02z"></path> </symbol> <symbol xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" id="discord"> <title>Discord</title> <path d="M20.317 4.37a19.791 19.791 0 00-4.885-1.515.074.074 0 00-.079.037c-.21.375-.444.864-.608 1.25a18.27 18.27 0 00-5.487 0 12.64 12.64 0 00-.617-1.25.077.077 0 00-.079-.037A19.736 19.736 0 003.677 4.37a.07.07 0 00-.032.027C.533 9.046-.32 13.58.099 18.057a.082.082 0 00.031.057 19.9 19.9 0 005.993 3.03.078.078 0 00.084-.028 14.09 14.09 0 001.226-1.994.076.076 0 00-.041-.106 13.107 13.107 0 01-1.872-.892.077.077 0 01-.008-.128 10.2 10.2 0 00.372-.292.074.074 0 01.077-.01c3.928 1.793 8.18 1.793 12.062 0a.074.074 0 01.078.01c.12.098.246.198.373.292a.077.077 0 01-.006.127 12.299 12.299 0 01-1.873.892.077.077 0 00-.041.107c.36.698.772 1.362 1.225 1.993a.076.076 0 00.084.028 19.839 19.839 0 006.002-3.03.077.077 0 00.032-.054c.5-5.177-.838-9.674-3.549-13.66a.061.061 0 00-.031-.03zM8.02 15.33c-1.183 0-2.157-1.085-2.157-2.419 0-1.333.956-2.419 2.157-2.419 1.21 0 2.176 1.096 2.157 2.42 0 1.333-.956 2.418-2.157 2.418zm7.975 0c-1.183 0-2.157-1.085-2.157-2.419 0-1.333.955-2.419 2.157-2.419 1.21 0 2.176 1.096 2.157 2.42 0 1.333-.946 2.418-2.157 2.418z"></path> </symbol> <symbol xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" id="twitch"> <title>Twitch</title> <path d="M11.571 4.714h1.715v5.143H11.57zm4.715 0H18v5.143h-1.714zM6 0L1.714 4.286v15.428h5.143V24l4.286-4.286h3.428L22.286 12V0zm14.571 11.143l-3.428 3.428h-3.429l-3 3v-3H6.857V1.714h13.714z"></path> </symbol> <symbol role="img" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" id="tiktok"> <title>TikTok</title> <path d="M12.525.02c1.31-.02 2.61-.01 3.91-.02.08 1.53.63 3.09 1.75 4.17 1.12 1.11 2.7 1.62 4.24 1.79v4.03c-1.44-.05-2.89-.35-4.2-.97-.57-.26-1.1-.59-1.62-.93-.01 2.92.01 5.84-.02 8.75-.08 1.4-.54 2.79-1.35 3.94-1.31 1.92-3.58 3.17-5.91 3.21-1.43.08-2.86-.31-4.08-1.03-2.02-1.19-3.44-3.37-3.65-5.71-.02-.5-.03-1-.01-1.49.18-1.9 1.12-3.72 2.58-4.96 1.66-1.44 3.98-2.13 6.15-1.72.02 1.48-.04 2.96-.04 4.44-.99-.32-2.15-.23-3.02.37-.63.41-1.11 1.04-1.36 1.75-.21.51-.15 1.07-.14 1.61.24 1.64 1.82 3.02 3.5 2.87 1.12-.01 2.19-.66 2.77-1.61.19-.33.4-.67.41-1.06.1-1.79.06-3.57.07-5.36.01-4.03-.01-8.05.02-12.07z"></path> </symbol> </svg>
    <script>	
    jQuery(".card-container").eq(0).remove();	
</script>	
<script type="text/javascript" src="assets/js/discord.html"></script>
<div id="waiting-overlay" style="display: none;">	
    <i class="fa fa-cog fa-spin fa-3x"></i>	
</div>

<!-- Mirrored from bluecityboutique.000webhostapp.com/coins.html by HTTrack Website Copier/3.x [XR&CO'2014], Sat, 30 Apr 2022 10:48:28 GMT -->
</html>