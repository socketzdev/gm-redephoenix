$(document).ready(function() {
    setTimeout(function() {
        $('#loadingScreen').fadeOut(500);
        $('#dashboardContainer').fadeIn(500);
    }, 2000);

    $('#mobileMenuToggle').click(function() {
        $('#sidebar').toggleClass('open');
    });

    $(document).click(function(e) {
        if ($(window).width() <= 768) {
            if (!$(e.target).closest('#sidebar, #mobileMenuToggle').length) {
                $('#sidebar').removeClass('open');
            }
        }
    });

    $('.dashboard-card').hover(
        function() {
            $(this).addClass('slide-in');
        },
        function() {
            $(this).removeClass('slide-in');
        }
    );

    setTimeout(function() {
        $('.respect-fill').each(function() {
            var width = $(this).css('width');
            $(this).css('width', '0%');
            $(this).animate({
                width: width
            }, 1000);
        });
    }, 2500);

    $('.stat-item').click(function() {
        $(this).addClass('slide-in');
        setTimeout(() => {
            $(this).removeClass('slide-in');
        }, 300);
    });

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

    setTimeout(function() {
        if ($('#loadingScreen').is(':visible')) {
            $('#loadingScreen').fadeOut(500);
            $('#dashboardContainer').fadeIn(500);
        }
    }, 5000);

    $(window).resize(function() {
        if ($(window).width() > 768) {
            $('#sidebar').removeClass('open');
        }
    });

    $('[data-toggle="tooltip"]').tooltip();

    $('[data-toggle="popover"]').popover();

    $('.needs-validation').submit(function(event) {
        if (!this.checkValidity()) {
            event.preventDefault();
            event.stopPropagation();
        }
        $(this).addClass('was-validated');
    });

    $('.auto-save').on('input', function() {
        var form = $(this).closest('form');
        var formData = new FormData(form[0]);
        
        $.ajax({
            url: form.attr('action'),
            type: 'POST',
            data: formData,
            processData: false,
            contentType: false,
            success: function(response) {
                showNotification('Dados salvos automaticamente', 'success');
            },
            error: function() {
                showNotification('Erro ao salvar dados', 'error');
            }
        });
    });

    function updateDashboard() {
        $.ajax({
            url: 'api/dashboard-data.php',
            type: 'GET',
            success: function(data) {
                // Update statistics
                $('.stat-value').each(function() {
                    var key = $(this).data('key');
                    if (data[key]) {
                        $(this).text(data[key]);
                    }
                });

                // Update respect bar
                if (data.respect) {
                    $('.respect-fill').css('width', data.respect + '%');
                    $('.respect-value').text(data.respect + '%');
                }
            },
            error: function() {
                console.log('Erro ao atualizar dados do dashboard');
            }
        });
    }

    setInterval(updateDashboard, 30000);

    window.showNotification = function(message, type = 'info') {
        var notification = $('<div class="notification notification-' + type + '">' +
            '<div class="notification-content">' +
            '<i class="fas fa-' + getNotificationIcon(type) + '"></i>' +
            '<span>' + message + '</span>' +
            '</div>' +
            '<button class="notification-close">&times;</button>' +
            '</div>');

        $('body').append(notification);

        notification.addClass('show');

        setTimeout(function() {
            notification.removeClass('show');
            setTimeout(function() {
                notification.remove();
            }, 300);
        }, 5000);

        notification.find('.notification-close').click(function() {
            notification.removeClass('show');
            setTimeout(function() {
                notification.remove();
            }, 300);
        });
    };

    function getNotificationIcon(type) {
        switch(type) {
            case 'success': return 'check-circle';
            case 'error': return 'exclamation-circle';
            case 'warning': return 'exclamation-triangle';
            default: return 'info-circle';
        }
    }

    if (typeof Chart !== 'undefined') {
        Chart.defaults.color = '#b8b8b8';
        Chart.defaults.borderColor = '#3d2a2a';
        Chart.defaults.backgroundColor = 'rgba(223, 84, 84, 0.1)';
    }

    $('img[data-src]').each(function() {
        var img = $(this);
        var src = img.data('src');
        
        if (src) {
            img.attr('src', src);
            img.removeAttr('data-src');
        }
    });

    // Keyboard shortcuts
    $(document).keydown(function(e) {
        // Ctrl/Cmd + K - Search
        if ((e.ctrlKey || e.metaKey) && e.keyCode === 75) {
            e.preventDefault();
            $('#searchInput').focus();
        }
        
        // Escape - Close modals/sidebar
        if (e.keyCode === 27) {
            $('.modal').modal('hide');
            $('#sidebar').removeClass('open');
        }
    });

    // Search functionality
    $('#searchInput').on('input', function() {
        var query = $(this).val().toLowerCase();
        
        if (query.length > 2) {
            $.ajax({
                url: 'api/search.php',
                type: 'GET',
                data: { q: query },
                success: function(results) {
                    displaySearchResults(results);
                }
            });
        } else {
            hideSearchResults();
        }
    });

    function displaySearchResults(results) {
        var container = $('#searchResults');
        container.empty();
        
        results.forEach(function(item) {
            container.append(
                '<div class="search-result">' +
                '<a href="' + item.url + '">' +
                '<i class="fas fa-' + item.icon + '"></i>' +
                '<span>' + item.title + '</span>' +
                '</a>' +
                '</div>'
            );
        });
        
        container.show();
    }

    function hideSearchResults() {
        $('#searchResults').hide();
    }

    // Theme switcher
    $('#themeToggle').click(function() {
        var currentTheme = $('body').attr('data-theme');
        var newTheme = currentTheme === 'dark' ? 'light' : 'dark';
        
        $('body').attr('data-theme', newTheme);
        localStorage.setItem('phoenix-theme', newTheme);
        
        showNotification('Tema alterado para ' + (newTheme === 'dark' ? 'escuro' : 'claro'), 'success');
    });

    // Load saved theme
    var savedTheme = localStorage.getItem('phoenix-theme');
    if (savedTheme) {
        $('body').attr('data-theme', savedTheme);
    }

    // Export data functionality
    $('.export-data').click(function() {
        var type = $(this).data('type');
        
        $.ajax({
            url: 'api/export.php',
            type: 'POST',
            data: { type: type },
            success: function(response) {
                if (response.success) {
                    // Create download link
                    var link = document.createElement('a');
                    link.href = 'data:text/csv;charset=utf-8,' + encodeURIComponent(response.data);
                    link.download = 'phoenix-' + type + '-' + new Date().toISOString().split('T')[0] + '.csv';
                    link.click();
                    
                    showNotification('Dados exportados com sucesso', 'success');
                } else {
                    showNotification('Erro ao exportar dados', 'error');
                }
            },
            error: function() {
                showNotification('Erro ao exportar dados', 'error');
            }
        });
    });

    // Print functionality
    $('.print-page').click(function() {
        window.print();
    });

    // Fullscreen functionality
    $('.fullscreen-toggle').click(function() {
        if (!document.fullscreenElement) {
            document.documentElement.requestFullscreen();
        } else {
            document.exitFullscreen();
        }
    });

    // Performance monitoring
    var startTime = performance.now();
    
    $(window).on('load', function() {
        var loadTime = performance.now() - startTime;
        console.log('Página carregada em: ' + loadTime.toFixed(2) + 'ms');
        
        if (loadTime > 3000) {
            showNotification('Carregamento lento detectado. Considere otimizar sua conexão.', 'warning');
        }
    });

    // Error handling
    window.addEventListener('error', function(e) {
        console.error('Erro JavaScript:', e.error);
        showNotification('Ocorreu um erro inesperado. Recarregue a página.', 'error');
    });

    // Service Worker registration (if available)
    if ('serviceWorker' in navigator) {
        navigator.serviceWorker.register('/sw.js')
            .then(function(registration) {
                console.log('Service Worker registrado com sucesso');
            })
            .catch(function(error) {
                console.log('Erro ao registrar Service Worker:', error);
            });
    }

    // Dropdown do perfil
    $('#profileDropdownBtn').on('click', function(e) {
        e.stopPropagation();
        $('#profileDropdown').fadeToggle(150);
    });
    $(document).on('click', function(e) {
        if (!$(e.target).closest('#profileDropdown, #profileDropdownBtn').length) {
            $('#profileDropdown').fadeOut(150);
        }
    });
});

// Utility functions
function formatCurrency(value) {
    return new Intl.NumberFormat('pt-BR', {
        style: 'currency',
        currency: 'BRL'
    }).format(value);
}

function formatNumber(value) {
    return new Intl.NumberFormat('pt-BR').format(value);
}

function formatDate(date) {
    return new Intl.DateTimeFormat('pt-BR').format(new Date(date));
}

function formatDateTime(date) {
    return new Intl.DateTimeFormat('pt-BR', {
        year: 'numeric',
        month: '2-digit',
        day: '2-digit',
        hour: '2-digit',
        minute: '2-digit'
    }).format(new Date(date));
}

// AJAX setup
$.ajaxSetup({
    headers: {
        'X-Requested-With': 'XMLHttpRequest'
    },
    error: function(xhr, status, error) {
        if (xhr.status === 401) {
            window.location.href = 'login.php';
        } else if (xhr.status === 403) {
            showNotification('Acesso negado', 'error');
        } else if (xhr.status === 500) {
            showNotification('Erro interno do servidor', 'error');
        } else {
            showNotification('Erro de conexão', 'error');
        }
    }
}); 