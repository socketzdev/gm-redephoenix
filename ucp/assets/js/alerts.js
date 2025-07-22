class PhoenixAlert {
    constructor() {
        this.init();
    }

    init() {
        // Criar container se não existir
        if (!document.querySelector('.phoenix-alert-container')) {
            const container = document.createElement('div');
            container.className = 'phoenix-alert-container';
            document.body.appendChild(container);
        }
    }

    createAlert(type, title, message, duration = 5000) {
        const alertElement = document.createElement('div');
        alertElement.className = `phoenix-alert ${type}`;
        
        // Ícones mais simples que funcionam sem Font Awesome
        let icon = '';
        switch(type) {
            case 'success':
                icon = '?';
                break;
            case 'error':
                icon = '?';
                break;
            case 'info':
                icon = '?';
                break;
            case 'warning':
                icon = '?';
                break;
        }

        alertElement.innerHTML = `
            <div class="phoenix-alert-icon">${icon}</div>
            <div class="phoenix-alert-content">
                <h4 class="phoenix-alert-title">${title}</h4>
                <p class="phoenix-alert-message">${message}</p>
            </div>
            <button class="phoenix-alert-close" aria-label="Fechar">?</button>
        `;

        const container = document.querySelector('.phoenix-alert-container');
        container.appendChild(alertElement);

        // Mostrar alerta com animação
        setTimeout(() => alertElement.classList.add('show'), 10);

        // Configurar botão de fechar
        const closeButton = alertElement.querySelector('.phoenix-alert-close');
        closeButton.addEventListener('click', () => this.closeAlert(alertElement));

        // Auto-fechar após duração
        if (duration) {
            setTimeout(() => this.closeAlert(alertElement), duration);
        }
    }

    closeAlert(alertElement) {
        alertElement.classList.add('fade-out');
        setTimeout(() => alertElement.remove(), 300);
    }

    success(title, message, duration) {
        this.createAlert('success', title, message, duration);
    }

    error(title, message, duration) {
        this.createAlert('error', title, message, duration);
    }

    info(title, message, duration) {
        this.createAlert('info', title, message, duration);
    }

    warning(title, message, duration) {
        this.createAlert('warning', title, message, duration);
    }
}

// Criar instância global
window.phoenixAlert = new PhoenixAlert(); 