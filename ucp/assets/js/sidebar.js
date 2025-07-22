$(document).ready(function() {
    initializeSidebar();
    
    highlightCurrentPage();
    
    initializeSubmenus();
    
    initializeResponsiveSidebar();
});

function initializeSidebar() {
    $('#mobileMenuToggle').click(function() {
        $('#sidebar').toggleClass('open');
        $('body').toggleClass('sidebar-open');
    });

    $(document).click(function(e) {
        if ($(window).width() <= 768) {
            if (!$(e.target).closest('#sidebar, #mobileMenuToggle').length) {
                $('#sidebar').removeClass('open');
                $('body').removeClass('sidebar-open');
            }
        }
    });

    $(window).resize(function() {
        if ($(window).width() > 768) {
            $('#sidebar').removeClass('open');
            $('body').removeClass('sidebar-open');
        }
    });

    $('.nav-link').hover(
        function() {
            $(this).addClass('hover');
        },
        function() {
            $(this).removeClass('hover');
        }
    );

    $('.nav-link').click(function() {
        $('.nav-link').removeClass('active');
        $(this).addClass('active');
        
        localStorage.setItem('phoenix-active-page', $(this).attr('href'));
    });
}

function highlightCurrentPage() {
    var currentPage = window.location.pathname.split('/').pop();
    var activePage = localStorage.getItem('phoenix-active-page');
    
    $('.nav-link').removeClass('active');
    
    $('.nav-link').each(function() {
        var href = $(this).attr('href');
        if (href === currentPage || href === activePage) {
            $(this).addClass('active');
            
            var sidebar = $('#sidebar');
            var activeItem = $(this);
            var sidebarHeight = sidebar.height();
            var itemTop = activeItem.position().top;
            var itemHeight = activeItem.height();
            
            if (itemTop + itemHeight > sidebarHeight) {
                sidebar.scrollTop(itemTop - sidebarHeight / 2);
            }
        }
    });
}

function initializeSubmenus() {
    $('.has-submenu > a').click(function(e) {
        e.preventDefault();
        
        var parent = $(this).parent();
        var submenu = parent.find('.submenu');
        var arrow = $(this).find('.submenu-arrow');
        
        // Close other submenus
        $('.has-submenu').not(parent).removeClass('open');
        $('.submenu').not(submenu).slideUp(200);
        $('.submenu-arrow').not(arrow).removeClass('rotated');
        
        // Toggle current submenu
        parent.toggleClass('open');
        submenu.slideToggle(200);
        arrow.toggleClass('rotated');
    });

    // Submenu item click
    $('.submenu a').click(function() {
        $('.submenu a').removeClass('active');
        $(this).addClass('active');
        
        // Store active submenu item
        localStorage.setItem('phoenix-active-submenu', $(this).attr('href'));
    });
}

function initializeResponsiveSidebar() {
    // Check initial screen size
    if ($(window).width() <= 768) {
        $('#sidebar').addClass('mobile');
    }

    // Handle orientation change
    $(window).on('orientationchange', function() {
        setTimeout(function() {
            if ($(window).width() <= 768) {
                $('#sidebar').addClass('mobile');
            } else {
                $('#sidebar').removeClass('mobile');
            }
        }, 100);
    });

    // Touch gestures for mobile
    if ('ontouchstart' in window) {
        var startX, startY, endX, endY;
        var threshold = 50;
        var restraint = 100;
        var allowedTime = 500;
        var startTime;

        $('#sidebar').on('touchstart', function(e) {
            startX = e.originalEvent.touches[0].pageX;
            startY = e.originalEvent.touches[0].pageY;
            startTime = new Date().getTime();
        });

        $('#sidebar').on('touchend', function(e) {
            endX = e.originalEvent.changedTouches[0].pageX;
            endY = e.originalEvent.changedTouches[0].pageY;
            var elapsedTime = new Date().getTime() - startTime;

            if (elapsedTime <= allowedTime) {
                if (Math.abs(endX - startX) >= threshold && Math.abs(endY - startY) <= restraint) {
                    if (endX < startX) {
                        // Swipe left - close sidebar
                        $('#sidebar').removeClass('open');
                        $('body').removeClass('sidebar-open');
                    }
                }
            }
        });
    }
}

// Sidebar animations
function animateSidebar() {
    $('.nav-item').each(function(index) {
        $(this).css({
            'animation-delay': (index * 0.1) + 's'
        });
    });
}

// Sidebar search functionality
function initializeSidebarSearch() {
    $('#sidebarSearch').on('input', function() {
        var query = $(this).val().toLowerCase();
        
        $('.nav-item').each(function() {
            var text = $(this).text().toLowerCase();
            if (text.includes(query)) {
                $(this).show();
            } else {
                $(this).hide();
            }
        });
        
        // Show/hide search results indicator
        if (query.length > 0) {
            $('#searchResults').show();
        } else {
            $('#searchResults').hide();
        }
    });
}

// Sidebar collapse/expand functionality
function toggleSidebarCollapse() {
    var sidebar = $('#sidebar');
    var mainContent = $('.main-content');
    
    if (sidebar.hasClass('collapsed')) {
        sidebar.removeClass('collapsed');
        mainContent.removeClass('expanded');
        localStorage.setItem('phoenix-sidebar-collapsed', 'false');
    } else {
        sidebar.addClass('collapsed');
        mainContent.addClass('expanded');
        localStorage.setItem('phoenix-sidebar-collapsed', 'true');
    }
}

// Load sidebar state
function loadSidebarState() {
    var collapsed = localStorage.getItem('phoenix-sidebar-collapsed');
    if (collapsed === 'true') {
        $('#sidebar').addClass('collapsed');
        $('.main-content').addClass('expanded');
    }
}

// Sidebar theme integration
function updateSidebarTheme(theme) {
    var sidebar = $('#sidebar');
    
    if (theme === 'dark') {
        sidebar.addClass('theme-dark');
        sidebar.removeClass('theme-light');
    } else {
        sidebar.addClass('theme-light');
        sidebar.removeClass('theme-dark');
    }
}

// Sidebar notifications
function showSidebarNotification(message, type = 'info') {
    var notification = $('<div class="sidebar-notification sidebar-notification-' + type + '">' +
        '<div class="notification-content">' +
        '<i class="fas fa-' + getNotificationIcon(type) + '"></i>' +
        '<span>' + message + '</span>' +
        '</div>' +
        '<button class="notification-close">&times;</button>' +
        '</div>');

    $('#sidebar').append(notification);

    // Animate in
    setTimeout(function() {
        notification.addClass('show');
    }, 100);

    // Auto remove after 3 seconds
    setTimeout(function() {
        notification.removeClass('show');
        setTimeout(function() {
            notification.remove();
        }, 300);
    }, 3000);

    // Manual close
    notification.find('.notification-close').click(function() {
        notification.removeClass('show');
        setTimeout(function() {
            notification.remove();
        }, 300);
    });
}

function getNotificationIcon(type) {
    switch(type) {
        case 'success': return 'check-circle';
        case 'error': return 'exclamation-circle';
        case 'warning': return 'exclamation-triangle';
        default: return 'info-circle';
    }
}

// Sidebar shortcuts
$(document).keydown(function(e) {
    // Ctrl/Cmd + B - Toggle sidebar
    if ((e.ctrlKey || e.metaKey) && e.keyCode === 66) {
        e.preventDefault();
        toggleSidebarCollapse();
    }
    
    // Escape - Close sidebar on mobile
    if (e.keyCode === 27 && $(window).width() <= 768) {
        $('#sidebar').removeClass('open');
        $('body').removeClass('sidebar-open');
    }
});

// Initialize everything when DOM is ready
$(document).ready(function() {
    loadSidebarState();
    animateSidebar();
    initializeSidebarSearch();
    
    // Sidebar collapse button
    $('#sidebarCollapse').click(function() {
        toggleSidebarCollapse();
    });
    
    // Theme toggle integration
    $('#themeToggle').click(function() {
        var currentTheme = $('body').attr('data-theme');
        var newTheme = currentTheme === 'dark' ? 'light' : 'dark';
        updateSidebarTheme(newTheme);
    });
}); 