<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="kyc.aspx.cs" Inherits="WebApp.kyc" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Rastriya Krishi Company Nepal Ltd - Dashboard</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <link href="Content/bootstrap.min.css" rel="stylesheet" />

    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            padding: 20px;
        }

        .dashboard-container {
            max-width: 1200px;
            margin: 0 auto;
            background: linear-gradient(170deg, #1D8ECA, #43a0cc, #56e9ae33, #7af991);
            border-radius: 30px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            padding: 40px;
        }

        .dashboard-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid #e0e0e0;
        }

        .logo-section {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .logo {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #4CAF50, #2E7D32);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 40px;
            color: white;
            box-shadow: 0 5px 15px rgba(76, 175, 80, 0.3);
        }

        .company-info h1 {
            font-size: 28px;
            font-weight: bold;
            color: #333;
            margin-bottom: 5px;
        }

        .company-info p {
            font-size: 14px;
            color: #666;
            margin: 0;
        }

        .welcome-section {
            color: white;
            padding: 25px 30px;
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.3);
        }

        .welcome-section h2 {
            font-size: 22px;
            font-weight: bold;
            margin-bottom: 5px;
        }

        h2 {
            color: white;
            text-align: center;
            font-size: 32px;
            font-weight: bold;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.3);
        }

        .search-box {
            margin-bottom: 30px;
        }

        .search-box input {
            width: 100%;
            padding: 15px 20px;
            border: 2px solid #e0e0e0;
            border-radius: 15px;
            font-size: 16px;
            background: #f5f5f5;
            transition: all 0.3s ease;
        }

        .search-box input:focus {
            outline: none;
            border-color: #667eea;
            background: white;
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.2);
        }

        .menu-grid {
            display: grid;
            grid-template-columns: repeat(5, 1fr);
            gap: 20px;
            margin-bottom: 30px;
        }

        .menu-item {
            background: white;
            border: 2px solid #e0e0e0;
            border-radius: 20px;
            padding: 25px 15px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .menu-item:hover {
            transform: translateY(-8px);
            box-shadow: 0 12px 24px rgba(0, 0, 0, 0.15);
            border-color: #667eea;
        }

        .menu-icon {
            width: 80px;
            height: 80px;
            margin: 0 auto 15px;
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 40px;
            transition: all 0.3s ease;
        }

        .menu-icon .icon-img {
            width: 50px;
            height: 50px;
            object-fit: contain;
        }

        .menu-item:hover .menu-icon {
            transform: scale(1.1);
        }

        .menu-item h3 {
            font-size: 16px;
            font-weight: 600;
            color: #333;
            margin: 0;
        }

        @media (max-width: 1200px) {
            .menu-grid { grid-template-columns: repeat(4, 1fr); }
        }

        @media (max-width: 992px) {
            .menu-grid { grid-template-columns: repeat(3, 1fr); }
        }

        @media (max-width: 768px) {
            .menu-grid { grid-template-columns: repeat(2, 1fr); }
            .dashboard-header { flex-direction: column; text-align: center; }
            .company-info h1 { font-size: 22px; }
        }

        @media (max-width: 576px) {
            .menu-grid { grid-template-columns: 1fr; }
            .dashboard-container { padding: 20px; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager runat="server" EnablePageMethods="true" />
        <div class="dashboard-container">
            <h2>SKYWINGS</h2>

            <div class="dashboard-header">
                <div class="logo-section">
                    <div class="logo">🌾</div>
                    <div class="company-info">
                        <h1>Rastriya Krishi Company Nepal Ltd</h1>
                        <p>Madhyapur Thimi -3, Kausaltar</p>
                    </div>
                </div>

                <div class="welcome-section">
                    <h2>Welcome, Mr Raj Kumar Shrestha</h2>
                    <p>Manager, Administrative Department</p>
                </div>
            </div>

            <div class="search-box">
                <input type="text" id="searchMenu" placeholder="Search Menu" />
            </div>

            <div class="menu-grid" id="menuGrid"></div>

            <div class="pagination-controls" id="paginationControls" style="display:none; margin-top:20px; text-align:center;">
                <button id="btnFirst" class="btn btn-sm btn-outline-primary">⏮ First</button>
                <button id="btnPrev" class="btn btn-sm btn-outline-primary">◀ Prev</button>
                <span id="pageInfo" style="margin:0 15px; font-weight:bold;"></span>
                <button id="btnNext" class="btn btn-sm btn-outline-primary">Next ▶</button>
                <button id="btnLast" class="btn btn-sm btn-outline-primary">Last ⏭</button>
            </div>
        </div>
    </form>

    <script src="Scripts/jquery-3.7.0.min.js"></script>
    <script src="Scripts/bootstrap.bundle.min.js"></script>

    <script type="text/javascript">
        // ========================================
        // GLOBAL VARIABLES
        // ========================================
        var allMenuData = [];              // Holds all parent menu items (childOf === null)
        var ITEMS_PER_PAGE = 10;           // Number of items to show per page
        var currentPage = 1;               // Current page number
        var isSearching = false;           // Flag to track if user is searching

        // ========================================
        // DOCUMENT READY - INITIALIZE
        // ========================================
        $(document).ready(function () {
            loadMenuData();  // Load menu.json and display first page
            hookEvents();    // Wire up all event handlers (click, search, hover, pagination)
        });

        // ========================================
        // LOAD MENU DATA FROM JSON
        // ========================================
        // Fetches Content/menu.json using jQuery AJAX and populates allMenuData with ALL items
        function loadMenuData() {
            $.getJSON('Content/menu.json', function (data) {
                // Load ALL menu items (both parent and child items)
                allMenuData = data;
                
                // Display first page with pagination
                currentPage = 1;
                displayPage(currentPage);
            }).fail(function (jqXHR, textStatus, errorThrown) {
                console.error('Failed to load menu.json:', textStatus, errorThrown);
                $('#menuGrid').html(
                    '<p style="color:red;text-align:center;">Could not load menu data from Content/menu.json</p>'
                );
            });
        }

        // ========================================
        // BUILD ICON HTML (IMAGE OR EMOJI)
        // ========================================
        // Constructs the <img> tag with proper src path (Content/ + filename) or falls back to emoji
        // Since images are missing (404s), emoji fallback will be used automatically
        function buildIconHtml(item) {
            var imgSrc = '';

            // 1. Check if remarks field contains a .png file
            if (item.remarks && item.remarks.toLowerCase().endsWith('.png')) {
                imgSrc = 'Images/Menu/' + item.remarks;
            }
            // 2. Otherwise, check if icon field contains a .png file
            else if (item.icon && item.icon.toLowerCase().endsWith('.png')) {
                imgSrc = 'Images/Menu/' + item.icon;
            }

            // Get emoji for this item (used as fallback or default)
            var emojiIcon = getEmojiByName(item.name);

            // If we found a valid image path, try to load it with onerror fallback
            if (imgSrc) {
                return '<img src="' + imgSrc + '" alt="' + item.name + '" ' +
                       'style="max-width:60px;max-height:60px;" ' +
                       'onerror="this.style.display=\'none\';var span=document.createElement(\'span\');' +
                       'span.style.fontSize=\'45px\';span.textContent=\'' + emojiIcon + '\';' +
                       'this.parentNode.appendChild(span);" />';
            }

            // No valid image found, return emoji directly
            return '<span style="font-size:45px;">' + emojiIcon + '</span>';
        }

        // ========================================
        // GET EMOJI BY KEYWORD MATCHING
        // ========================================
        // Maps keywords in the menu name to appropriate emojis with case-insensitive substring matching
        function getEmojiByName(name) {
            var n = (name || '').toLowerCase();
            
            // Keyword-based emoji mapping (check in order of specificity)
            if (n.indexOf('dashboard') !== -1) return '📊';
            if (n.indexOf('account') !== -1) return '💼';
            if (n.indexOf('transaction') !== -1) return '💱';
            if (n.indexOf('deposit') !== -1) return '💵';
            if (n.indexOf('withdrawal') !== -1) return '🏧';
            if (n.indexOf('loan') !== -1) return '💳';
            if (n.indexOf('report') !== -1) return '📈';
            if (n.indexOf('admin') !== -1) return '⚙️';
            if (n.indexOf('utilities') !== -1) return '🔧';
            if (n.indexOf('fixed') !== -1) return '🔒';
            if (n.indexOf('periodic') !== -1) return '🔄';
            if (n.indexOf('share') !== -1) return '📊';
            if (n.indexOf('kyc') !== -1) return '👤';
            if (n.indexOf('memo') !== -1) return '📝';
            if (n.indexOf('microfinance') !== -1) return '🏦';
            if (n.indexOf('backup') !== -1 || n.indexOf('back up') !== -1) return '💾';
            if (n.indexOf('operation') !== -1) return '⚡';
            if (n.indexOf('member') !== -1) return '👥';
            
            // Default fallback emoji
            return '📋';
        }

        // ========================================
        // DISPLAY PAGE WITH PAGINATION
        // ========================================
        // Displays a specific page of menu items with pagination controls
        function displayPage(pageNumber) {
            var totalItems = allMenuData.length;
            var totalPages = Math.ceil(totalItems / ITEMS_PER_PAGE);
            
            // Ensure page number is within valid range
            if (pageNumber < 1) pageNumber = 1;
            if (pageNumber > totalPages) pageNumber = totalPages;
            currentPage = pageNumber;
            
            // Calculate start and end indices for current page
            var startIndex = (currentPage - 1) * ITEMS_PER_PAGE;
            var endIndex = startIndex + ITEMS_PER_PAGE;
            var pageItems = allMenuData.slice(startIndex, endIndex);
            
            // Display items for current page
            displayMenuItems(pageItems);
            
            // Update pagination controls
            updatePaginationControls(totalPages);
        }

        // ========================================
        // UPDATE PAGINATION CONTROLS
        // ========================================
        // Updates the pagination buttons and page info display
        function updatePaginationControls(totalPages) {
            var $controls = $('#paginationControls');
            
            if (isSearching || totalPages <= 1) {
                $controls.hide();
                return;
            }
            
            $controls.show();
            $('#pageInfo').text('Page ' + currentPage + ' of ' + totalPages);
            
            // Enable/disable buttons based on current page
            $('#btnFirst, #btnPrev').prop('disabled', currentPage === 1);
            $('#btnNext, #btnLast').prop('disabled', currentPage === totalPages);
        }

        // ========================================
        // DISPLAY MENU ITEMS IN GRID
        // ========================================
        // Renders the given array of menu items to #menuGrid with entrance animation
        function displayMenuItems(items) {
            var $menuGrid = $('#menuGrid');
            $menuGrid.empty();

            if (items.length === 0) {
                $menuGrid.html('<p style="text-align:center;color:#666;padding:40px;">No menu items found</p>');
                return;
            }

            $.each(items, function (index, item) {
                var iconHtml = buildIconHtml(item);
                var url = item.url || '#';

                // Create menu item with data attributes and initial animation state
                var $menuItem = $('<div/>', {
                    'class': 'menu-item',
                    'data-name': (item.name || '').toLowerCase(),
                    'data-url': url,
                    css: {
                        opacity: 0,
                        transform: 'translateY(20px)'
                    }
                });

                var $iconDiv = $('<div/>', { 'class': 'menu-icon' }).html(iconHtml);
                var $title = $('<h3/>').text(item.name);

                $menuItem.append($iconDiv).append($title);
                $menuGrid.append($menuItem);
            });

            // Entrance animation: fade in and slide up each item with staggered delay
            $('.menu-item').each(function (i) {
                var $el = $(this);
                setTimeout(function () {
                    $el.animate({ opacity: 1 }, 300);
                    $el.css('transform', 'translateY(0)');
                }, i * 50);
            });
        }

        // ========================================
        // HOOK UP ALL EVENT LISTENERS
        // ========================================
        function hookEvents() {
            // ===== CLICK NAVIGATION =====
            // Navigate to the menu item's URL or show alert if URL is empty/null/#
            $(document).on('click', '.menu-item', function () {
                var $this = $(this);
                var title = $this.find('h3').text();
                var url = $this.data('url');

                // Click feedback animation (scale down briefly)
                $this.css('transform', 'scale(0.95)');
                setTimeout(function () {
                    $this.css('transform', '');
                }, 200);

                // Navigate if URL is valid, otherwise show alert
                if (url && url !== '#' && url !== 'null') {
                    window.location.href = url;
                } else {
                    alert('Opening ' + title + ' module...');
                }
            });

            // ===== SEARCH FUNCTIONALITY =====
            // Filters menu items by name or moduleId on keyup
            // When empty: return to paginated view
            // When searching: show ALL matching items (no pagination)
            $('#searchMenu').on('keyup', function () {
                var value = $(this).val().toLowerCase().trim();

                // If search is empty, return to paginated view
                if (value === '') {
                    isSearching = false;
                    displayPage(currentPage);
                    return;
                }

                // Filter allMenuData by searching in name or moduleId (substring match, case-insensitive)
                // Display ALL matching items - no pagination during search
                isSearching = true;
                var filtered = $.grep(allMenuData, function (item) {
                    var name = (item.name || '').toLowerCase();
                    var moduleId = (item.moduleId || '').toLowerCase();
                    return name.indexOf(value) !== -1 || moduleId.indexOf(value) !== -1;
                });

                displayMenuItems(filtered);
                $('#paginationControls').hide();
            });

            // ===== PAGINATION CONTROLS =====
            // Wire up pagination button click handlers with event.stopPropagation()
            $('#btnFirst').on('click', function (e) {
                e.preventDefault();
                e.stopPropagation();
                if (!isSearching) displayPage(1);
            });

            $('#btnPrev').on('click', function (e) {
                e.preventDefault();
                e.stopPropagation();
                if (!isSearching && currentPage > 1) displayPage(currentPage - 1);
            });

            $('#btnNext').on('click', function (e) {
                e.preventDefault();
                e.stopPropagation();
                if (!isSearching) {
                    var totalPages = Math.ceil(allMenuData.length / ITEMS_PER_PAGE);
                    if (currentPage < totalPages) displayPage(currentPage + 1);
                }
            });

            $('#btnLast').on('click', function (e) {
                e.preventDefault();
                e.stopPropagation();
                if (!isSearching) {
                    var totalPages = Math.ceil(allMenuData.length / ITEMS_PER_PAGE);
                    displayPage(totalPages);
                }
            });

            // ===== HOVER ANIMATION =====
            // Scale and rotate icon on hover for visual feedback
            $(document).on('mouseenter', '.menu-item', function () {
                $(this).find('.menu-icon').css('transform', 'scale(1.1) rotate(5deg)');
            }).on('mouseleave', '.menu-item', function () {
                $(this).find('.menu-icon').css('transform', '');
            });
        }
    </script>
</body>
</html>
