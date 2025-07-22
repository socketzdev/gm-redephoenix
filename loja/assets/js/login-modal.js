document.addEventListener('DOMContentLoaded', function() {
    const modal = document.getElementById('loginModal');
    const closeBtn = document.getElementById('loginModalClose');
    const form = document.getElementById('loginForm');
    const usernameInput = document.getElementById('username');
    const submitButton = document.getElementById('submitButton');
    let verificandoJogador = false;

    function toggleModalScroll(isOpen) {
        document.body.classList.toggle('modal-open', isOpen);
    }

    if (closeBtn) {
        closeBtn.addEventListener('click', function() {
            modal.style.display = 'none';
            toggleModalScroll(false);
        });
    }

    window.addEventListener('click', function(event) {
        if (event.target === modal) {
            modal.style.display = 'none';
            toggleModalScroll(false);
        }
    });

    modal.addEventListener('wheel', function(event) {
        event.stopPropagation();
    });

    document.addEventListener('wheel', function(event) {
        if (modal.style.display === 'block') {
            event.preventDefault();
        }
    }, { passive: false });

    function showError(message) {
        const errorDiv = document.getElementById('loginError');
        if (errorDiv) {
            errorDiv.textContent = message;
            errorDiv.style.display = 'block';
        } else {
            alert(message);
        }
    }

    function clearError() {
        const errorDiv = document.getElementById('loginError');
        if (errorDiv) {
            errorDiv.style.display = 'none';
        }
    }

    function showSuccess(message) {
        const successDiv = document.getElementById('loginSuccess');
        if (successDiv) {
            successDiv.textContent = message;
            successDiv.style.display = 'block';
        }
    }

    async function fazerLogin(username) {
        if (verificandoJogador) return;
        verificandoJogador = true;

        if (submitButton) {
            submitButton.disabled = true;
            submitButton.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Fazendo login...';
        }

        try {
            const formData = new FormData();
            formData.append('username', username);

            const response = await fetch('verificar_jogador.php', {
                method: 'POST',
                body: formData
            });

            if (!response.ok) {
                throw new Error(`HTTP error! status: ${response.status}`);
            }

            const data = await response.json();

            if (!data.success) {
                showError(data.message);
                if (submitButton) {
                    submitButton.disabled = false;
                    submitButton.innerHTML = 'Entrar';
                }
                verificandoJogador = false;
                return;
            }

            const loginResponse = await fetch('salvar_conta.php', {
                method: 'POST',
                body: formData
            });

            if (!loginResponse.ok) {
                throw new Error(`HTTP error! status: ${loginResponse.status}`);
            }

            const loginData = await loginResponse.json();

            if (loginData.success) {
                clearError();
                showSuccess(loginData.message);
                
                localStorage.setItem('jogador', JSON.stringify(data.jogador));
                
                setTimeout(() => {
                    window.location.href = loginData.redirect || 'coins.php';
                }, 1500);
            } else {
                showError(loginData.message);
                if (submitButton) {
                    submitButton.disabled = false;
                    submitButton.innerHTML = 'Entrar';
                }
            }

        } catch (error) {
            console.error('Erro:', error);
            showError('Erro ao conectar com o servidor. Tente novamente.');
            if (submitButton) {
                submitButton.disabled = false;
                submitButton.innerHTML = 'Entrar';
            }
        }

        verificandoJogador = false;
    }

    if (form) {
        form.addEventListener('submit', async function(event) {
            event.preventDefault();
            
            const username = usernameInput.value.trim();
            
            if (username === '') {
                showError('Por favor, informe seu username');
                return;
            }

            await fazerLogin(username);
        });
    }

    const jogadorSalvo = localStorage.getItem('jogador');
    if (!jogadorSalvo && modal) {
        modal.style.display = 'block';
        toggleModalScroll(true);
    }
}); 