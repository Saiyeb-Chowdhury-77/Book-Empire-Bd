<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BookemipreBd | Your Book Empire in BD</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&amp;family=Playfair+Display:wght@700&display=swap');
        
        :root {
            --red: #e50914;
        }
        
        * {
            transition-property: color, background-color, border-color, text-decoration-color, fill, stroke;
            transition-timing-function: cubic-bezier(0.4, 0, 0.2, 1);
            transition-duration: 150ms;
        }
        
        .tail-container * {
            font-family: 'Inter', system_ui, sans-serif;
        }
        
        .logo-font {
            font-family: 'Playfair Display', sans-serif;
        }

        .header {
            background: linear-gradient(to right, #111111, #1a1a1a);
            border-bottom: 3px solid #e50914;
        }
        
        .hero-bg {
            background: linear-gradient(90deg, #111111 0%, #1a1a1a 100%);
        }
        
        .product-card {
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }
        
        .product-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 20px 25px -5px rgb(229 9 20), 0 8px 10px -6px rgb(0 0 0);
        }
        
        .red-button {
            background: #e50914;
        }
        
        .red-button:hover {
            background: #b8070f;
            transform: scale(1.05);
        }
        
        .nav-link {
            position: relative;
        }
        
        .nav-link:after {
            content: '';
            position: absolute;
            width: 0;
            height: 3px;
            bottom: -2px;
            left: 0;
            background-color: #e50914;
        }
        
        .nav-link:hover:after {
            width: 100%;
        }
        
        .scroll-progress {
            height: 4px;
            background: linear-gradient(to right, #e50914 var(--scroll), #1a1a1a var(--scroll));
        }
    </style>
</head>
<body class="tail-container bg-[#0a0a0a] text-white">
    <!-- HEADER / NAVBAR -->
    <header class="header sticky top-0 z-50 shadow-2xl">
        <div class="max-w-7xl mx-auto">
            <!-- Top Bar -->
            <div class="flex items-center justify-between px-6 py-3 text-sm border-b border-gray-800">
                <div class="flex items-center gap-4">
                    <div class="flex items-center bg-black px-3 py-1 rounded-full border border-red-600 text-xs font-medium">
                        <i class="fa-solid fa-truck text-red-500 mr-1"></i>
                        FREE Delivery in Dhaka &amp; All over BD
                    </div>
                    <div class="text-xs flex items-center gap-1">
                        <span class="bg-green-500 text-black px-2 py-0.5 rounded">LIVE</span>
                        1,248 people shopping right now
                    </div>
                </div>
                
                <div class="flex items-center gap-6 text-xs">
                    <a href="#" class="flex items-center hover:text-red-500">
                        <i class="fa-solid fa-language mr-1"></i>
                        বাংলা / English
                    </a>
                    <a href="#" onclick="showLoginModal()" class="flex items-center hover:text-red-500">
                        <i class="fa-solid fa-user mr-1"></i>
                        Account
                    </a>
                    <a href="#" class="flex items-center hover:text-red-500">
                        <i class="fa-solid fa-heart mr-1"></i>
                        Wishlist
                    </a>
                    <div onclick="toggleCart()" class="flex items-center cursor-pointer hover:text-red-500 relative">
                        <i class="fa-solid fa-shopping-cart mr-1"></i>
                        Cart
                        <span id="cart-count" class="ml-1 bg-red-600 text-white text-[10px] font-bold w-5 h-5 flex items-center justify-center rounded-full">0</span>
                    </div>
                </div>
            </div>

            <!-- Main Navbar -->
            <div class="flex items-center justify-between px-6 py-5">
                <!-- Logo -->
                <div class="flex items-center gap-3">
                    <div class="w-10 h-10 bg-red-600 rounded-2xl flex items-center justify-center text-3xl shadow-inner">
                        📖
                    </div>
                    <div>
                        <h1 class="logo-font text-4xl tracking-tighter font-bold text-white">BookemipreBd</h1>
                        <p class="text-[10px] text-red-500 -mt-1 font-medium tracking-[2px]">YOUR BOOK EMPIRE IN BD</p>
                    </div>
                </div>

                <!-- Search Bar -->
                <div class="flex-1 max-w-2xl mx-8">
                    <div class="relative">
                        <input 
                            id="search-input"
                            type="text" 
                            placeholder="Search books, authors, publishers... (e.g. Atomic Habits, Humayun Ahmed)"
                            class="w-full bg-white text-black px-6 py-4 rounded-3xl text-lg focus:outline-none focus:ring-4 focus:ring-red-600/50 pl-14"
                            onkeyup="if(event.key === 'Enter') performSearch()">
                        <div class="absolute left-6 top-1/2 -translate-y-1/2 text-red-600">
                            <i class="fa-solid fa-magnifying-glass text-2xl"></i>
                        </div>
                        <button onclick="performSearch()" 
                                class="absolute right-2 top-1/2 -translate-y-1/2 bg-red-600 hover:bg-red-700 text-white px-8 py-3 rounded-3xl font-semibold flex items-center gap-2">
                            <i class="fa-solid fa-search"></i>
                            Search
                        </button>
                    </div>
                </div>

                <!-- Right Side -->
                <div class="flex items-center gap-8">
                    <a href="#" onclick="navigateToSection('deals')" 
                       class="flex flex-col items-center hover:text-red-500">
                        <i class="fa-solid fa-fire-flame-curved text-2xl"></i>
                        <span class="text-xs font-medium">Today's Deals</span>
                    </a>
                    <a href="#" onclick="navigateToSection('bestsellers')" 
                       class="flex flex-col items-center hover:text-red-500">
                        <i class="fa-solid fa-crown text-2xl"></i>
                        <span class="text-xs font-medium">Bestsellers</span>
                    </a>
                    <div onclick="toggleCart()" class="cursor-pointer flex flex-col items-center relative">
                        <div class="relative">
                            <i class="fa-solid fa-shopping-cart text-3xl"></i>
                            <span id="cart-count-header" class="absolute -top-2 -right-2 bg-red-600 text-white text-xs font-bold w-6 h-6 flex items-center justify-center rounded-full shadow-lg">0</span>
                        </div>
                        <span class="text-xs font-medium">Cart</span>
                    </div>
                    
                    <!-- Fake User Avatar -->
                    <div onclick="showLoginModal()" class="flex items-center gap-2 cursor-pointer">
                        <div class="w-9 h-9 bg-red-600 rounded-2xl flex items-center justify-center text-xl">🇧🇩</div>
                        <div>
                            <p class="text-sm font-semibold">Saiyeb</p>
                            <p class="text-[10px] text-red-500">Dhaka • Level 7</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Category Navigation -->
            <nav class="px-6 py-3 bg-black border-t border-red-900 flex items-center gap-8 text-sm font-medium overflow-x-auto">
                <a onclick="filterCategory('all')" class="nav-link px-5 py-2 hover:text-red-500 flex items-center gap-2 whitespace-nowrap">
                    <i class="fa-solid fa-house"></i> All Books
                </a>
                <a onclick="filterCategory('fiction')" class="nav-link px-5 py-2 hover:text-red-500 flex items-center gap-2 whitespace-nowrap">Fiction &amp; Novels</a>
                <a onclick="filterCategory('nonfiction')" class="nav-link px-5 py-2 hover:text-red-500 flex items-center gap-2 whitespace-nowrap">Non-Fiction</a>
                <a onclick="filterCategory('bangla')" class="nav-link px-5 py-2 hover:text-red-500 flex items-center gap-2 whitespace-nowrap">বাংলা বই</a>
                <a onclick="filterCategory('children')" class="nav-link px-5 py-2 hover:text-red-500 flex items-center gap-2 whitespace-nowrap">Children &amp; Young Adult</a>
                <a onclick="filterCategory('academic')" class="nav-link px-5 py-2 hover:text-red-500 flex items-center gap-2 whitespace-nowrap">Academic &amp; Textbooks</a>
                <a onclick="filterCategory('mystery')" class="nav-link px-5 py-2 hover:text-red-500 flex items-center gap-2 whitespace-nowrap">Mystery &amp; Thriller</a>
                <a onclick="filterCategory('selfhelp')" class="nav-link px-5 py-2 hover:text-red-500 flex items-center gap-2 whitespace-nowrap">Self Help &amp; Motivation</a>
                <div class="ml-auto flex items-center gap-2 text-red-500 text-xs font-bold">
                    <i class="fa-solid fa-truck-moving"></i>
                    SAME DAY DELIVERY IN DHAKA
                </div>
            </nav>
        </div>

        <!-- Scroll Progress -->
        <div id="scroll-progress" class="scroll-progress w-full"></div>
    </header>

    <!-- HERO BANNER -->
    <section class="hero-bg relative overflow-hidden">
        <div class="max-w-7xl mx-auto px-6 py-12 grid grid-cols-1 lg:grid-cols-12 gap-8 items-center">
            <div class="lg:col-span-7">
                <div class="inline-flex items-center bg-red-600 text-white text-sm font-bold px-6 py-2 rounded-3xl mb-6">
                    <i class="fa-solid fa-bolt mr-2"></i>
                    72-HOUR FLASH SALE • UP TO 70% OFF
                </div>
                <h1 class="text-7xl lg:text-8xl font-bold leading-none logo-font mb-4">
                    YOUR NEXT<br>CHAPTER STARTS<br><span class="text-red-500">HERE</span>
                </h1>
                <p class="text-2xl text-gray-300 mb-8 max-w-lg">BookemipreBd — Bangladesh's #1 online bookstore. Red hot deals. Black Friday every day.</p>
                
                <div class="flex items-center gap-4">
                    <button onclick="navigateToSection('featured')" 
                            class="red-button text-white px-12 py-5 rounded-3xl text-xl font-bold flex items-center gap-3">
                        <i class="fa-solid fa-book-open"></i>
                        SHOP NOW
                    </button>
                    <button onclick="navigateToSection('deals')" 
                            class="border-2 border-red-500 hover:bg-red-500/10 text-white px-8 py-5 rounded-3xl text-xl font-medium flex items-center gap-3">
                        <i class="fa-solid fa-fire"></i>
                        SEE TODAY'S DEALS
                    </button>
                </div>
                
                <div class="mt-10 flex items-center gap-8 text-sm">
                    <div class="flex items-center">
                        <i class="fa-solid fa-circle-check text-green-400 text-2xl mr-2"></i>
                        <div>Free shipping over ৳999</div>
                    </div>
                    <div class="flex items-center">
                        <i class="fa-solid fa-circle-check text-green-400 text-2xl mr-2"></i>
                        <div>1.4 million+ happy readers</div>
                    </div>
                    <div class="flex items-center">
                        <i class="fa-solid fa-circle-check text-green-400 text-2xl mr-2"></i>
                        <div>30-day easy returns</div>
                    </div>
                </div>
                
                <div class="mt-6 text-xs flex items-center gap-2 text-gray-400">
                    <div class="flex -space-x-4">
                        <div class="w-6 h-6 bg-red-500 rounded-full flex items-center justify-center text-xs">📚</div>
                        <div class="w-6 h-6 bg-yellow-400 rounded-full flex items-center justify-center text-xs">🔥</div>
                        <div class="w-6 h-6 bg-blue-400 rounded-full flex items-center justify-center text-xs">🇧🇩</div>
                    </div>
                    Trusted by readers in Dhaka, Chittagong, Sylhet &amp; 64 districts
                </div>
            </div>
            
            <!-- Hero Visual -->
            <div class="lg:col-span-5 relative">
                <div class="bg-gradient-to-br from-red-600/20 to-transparent border border-red-600/30 rounded-3xl p-8 relative">
                    <div class="text-center">
                        <div class="text-8xl mb-6">📖</div>
                        <h2 class="text-4xl font-bold mb-2">Atomic Habits</h2>
                        <p class="text-red-400 text-xl">James Clear • 70% OFF</p>
                        <div class="flex justify-center gap-4 mt-8">
                            <div class="bg-black text-white text-sm px-6 py-3 rounded-2xl flex items-center">
                                <span class="line-through text-gray-400 mr-2">৳1,299</span>
                                <span class="font-bold text-3xl">৳389</span>
                            </div>
                            <button onclick="quickAddToCart(1)" 
                                    class="red-button px-10 py-4 text-xl font-bold rounded-2xl flex items-center">
                                ADD TO CART
                            </button>
                        </div>
                    </div>
                    
                    <!-- Floating badges -->
                    <div class="absolute -top-4 -right-4 bg-white text-black text-xs font-bold px-5 py-2 rounded-3xl shadow-2xl flex items-center rotate-12">
                        🔥 #1 BESTSELLER
                    </div>
                    <div class="absolute -bottom-6 -left-6 bg-red-600 text-white text-xs font-bold px-5 py-2 rounded-3xl shadow-2xl flex items-center -rotate-12">
                        DELIVERED IN 4 HOURS
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- MINI BANNER: TRUST SIGNALS -->
    <div class="bg-black py-4 border-b border-red-900">
        <div class="max-w-7xl mx-auto px-6 flex items-center justify-center gap-12 text-sm font-medium">
            <div class="flex items-center gap-2">
                <i class="fa-solid fa-shield-halved text-red-500"></i>
                100% Original Books
            </div>
            <div class="flex items-center gap-2">
                <i class="fa-solid fa-credit-card text-red-500"></i>
                Secure Payment
            </div>
            <div class="flex items-center gap-2">
                <i class="fa-solid fa-headset text-red-500"></i>
                24/7 Bangla Support
            </div>
            <div class="flex items-center gap-2">
                <i class="fa-solid fa-star text-red-500"></i>
                4.98/5 from 89,421 reviews
            </div>
        </div>
    </div>

    <!-- TODAY'S DEALS -->
    <section id="deals" class="max-w-7xl mx-auto px-6 py-12">
        <div class="flex items-baseline justify-between mb-8">
            <h2 class="text-4xl font-bold flex items-center gap-3">
                <i class="fa-solid fa-fire text-red-500"></i> 
                TODAY'S RED HOT DEALS
            </h2>
            <a onclick="navigateToSection('featured')" class="text-red-500 flex items-center gap-2 text-lg hover:underline">
                View all deals <i class="fa-solid fa-arrow-right"></i>
            </a>
        </div>
        
        <div id="deals-grid" class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-6">
            <!-- Populated by JS -->
        </div>
    </section>

    <!-- FEATURED CATEGORIES -->
    <section class="bg-[#111] py-12">
        <div class="max-w-7xl mx-auto px-6">
            <h2 class="text-4xl font-bold mb-8">Shop by Category</h2>
            <div class="grid grid-cols-3 md:grid-cols-6 gap-4">
                <div onclick="filterCategory('fiction')" class="group bg-black hover:bg-red-600 rounded-3xl p-6 text-center cursor-pointer">
                    <div class="text-6xl mb-4 group-hover:scale-110">📖</div>
                    <h3 class="font-semibold text-xl">Fiction &amp; Novels</h3>
                    <p class="text-red-400 text-sm">1,892 books</p>
                </div>
                <div onclick="filterCategory('bangla')" class="group bg-black hover:bg-red-600 rounded-3xl p-6 text-center cursor-pointer">
                    <div class="text-6xl mb-4 group-hover:scale-110">🇧🇩</div>
                    <h3 class="font-semibold text-xl">বাংলা বই</h3>
                    <p class="text-red-400 text-sm">Humayun Ahmed, Zafar Iqbal</p>
                </div>
                <div onclick="filterCategory('selfhelp')" class="group bg-black hover:bg-red-600 rounded-3xl p-6 text-center cursor-pointer">
                    <div class="text-6xl mb-4 group-hover:scale-110">🧠</div>
                    <h3 class="font-semibold text-xl">Self Help</h3>
                    <p class="text-red-400 text-sm">Change your life today</p>
                </div>
                <div onclick="filterCategory('mystery')" class="group bg-black hover:bg-red-600 rounded-3xl p-6 text-center cursor-pointer">
                    <div class="text-6xl mb-4 group-hover:scale-110">🕵️</div>
                    <h3 class="font-semibold text-xl">Mystery &amp; Thriller</h3>
                    <p class="text-red-400 text-sm">Keep you up all night</p>
                </div>
                <div onclick="filterCategory('children')" class="group bg-black hover:bg-red-600 rounded-3xl p-6 text-center cursor-pointer">
                    <div class="text-6xl mb-4 group-hover:scale-110">🧸</div>
                    <h3 class="font-semibold text-xl">Kids &amp; Teens</h3>
                    <p class="text-red-400 text-sm">Harry Potter, Percy Jackson</p>
                </div>
                <div onclick="filterCategory('academic')" class="group bg-black hover:bg-red-600 rounded-3xl p-6 text-center cursor-pointer">
                    <div class="text-6xl mb-4 group-hover:scale-110">📚</div>
                    <h3 class="font-semibold text-xl">Textbooks &amp; Exam Prep</h3>
                    <p class="text-red-400 text-sm">HSC, University, IELTS</p>
                </div>
            </div>
        </div>
    </section>

    <!-- BESTSELLERS -->
    <section id="bestsellers" class="max-w-7xl mx-auto px-6 py-12">
        <div class="flex items-baseline justify-between mb-8">
            <h2 class="text-4xl font-bold">🔥 Bestsellers in Bangladesh</h2>
            <span class="text-sm bg-red-600 px-4 py-2 rounded-3xl">Updated 2 minutes ago</span>
        </div>
        
        <div id="bestsellers-grid" class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-6 gap-6">
            <!-- Populated by JS -->
        </div>
    </section>

    <!-- ALL PRODUCTS / FEATURED -->
    <section id="featured" class="max-w-7xl mx-auto px-6 py-12 bg-[#111]">
        <h2 class="text-4xl font-bold mb-8 flex items-center gap-3">
            <span>All Books</span> 
            <span id="active-filter" class="text-red-500 text-2xl"></span>
        </h2>
        
        <div id="products-grid" class="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 lg:grid-cols-6 gap-6">
            <!-- Populated by JS -->
        </div>
    </section>

    <!-- FOOTER -->
    <footer class="bg-black text-gray-400 pt-16 border-t-4 border-red-600">
        <div class="max-w-7xl mx-auto px-6">
            <div class="grid grid-cols-2 md:grid-cols-5 gap-8">
                <div>
                    <div class="flex items-center gap-3 mb-6">
                        <div class="w-10 h-10 bg-red-600 rounded-2xl flex items-center justify-center text-3xl">📖</div>
                        <h1 class="logo-font text-4xl text-white">BookemipreBd</h1>
                    </div>
                    <p class="text-sm">Bangladesh's largest online bookstore.<br>Red &amp; Black. Books &amp; Beyond.</p>
                    <div class="mt-6 flex gap-4 text-2xl">
                        <i class="fa-brands fa-facebook-f cursor-pointer hover:text-red-500"></i>
                        <i class="fa-brands fa-instagram cursor-pointer hover:text-red-500"></i>
                        <i class="fa-brands fa-tiktok cursor-pointer hover:text-red-500"></i>
                    </div>
                </div>
                
                <div>
                    <h4 class="font-semibold text-white mb-4">Shop</h4>
                    <ul class="space-y-2 text-sm">
                        <li><a href="#" class="hover:text-red-500">New Releases</a></li>
                        <li><a href="#" class="hover:text-red-500">Pre-orders</a></li>
                        <li><a href="#" class="hover:text-red-500">Coming Soon</a></li>
                        <li><a href="#" class="hover:text-red-500">Gift Cards</a></li>
                    </ul>
                </div>
                
                <div>
                    <h4 class="font-semibold text-white mb-4">Company</h4>
                    <ul class="space-y-2 text-sm">
                        <li><a href="#" class="hover:text-red-500">About BookemipreBd</a></li>
                        <li><a href="#" class="hover:text-red-500">Careers</a></li>
                        <li><a href="#" class="hover:text-red-500">Blog</a></li>
                        <li><a href="#" class="hover:text-red-500">Press</a></li>
                    </ul>
                </div>
                
                <div>
                    <h4 class="font-semibold text-white mb-4">Support</h4>
                    <ul class="space-y-2 text-sm">
                        <li><a href="#" class="hover:text-red-500">Track Order</a></li>
                        <li><a href="#" class="hover:text-red-500">Returns &amp; Refunds</a></li>
                        <li><a href="#" class="hover:text-red-500">Contact Us (24/7)</a></li>
                        <li><a href="#" class="hover:text-red-500">FAQs</a></li>
                    </ul>
                </div>
                
                <div class="col-span-2 md:col-span-1">
                    <h4 class="font-semibold text-white mb-4">Download the App</h4>
                    <div class="flex gap-3">
                        <div class="bg-white text-black flex-1 py-3 rounded-2xl text-center font-bold text-sm flex items-center justify-center">
                            <i class="fa-brands fa-google-play mr-2"></i> Google Play
                        </div>
                        <div class="bg-white text-black flex-1 py-3 rounded-2xl text-center font-bold text-sm flex items-center justify-center">
                            <i class="fa-brands fa-apple mr-2"></i> App Store
                        </div>
                    </div>
                    <p class="text-xs mt-8">Made with ❤️ in Dhaka, Bangladesh</p>
                    <p class="text-xs">© 2026 BookemipreBd. All Rights Reserved.</p>
                </div>
            </div>
            
            <div class="border-t border-gray-800 mt-16 py-8 text-center text-xs flex flex-col md:flex-row justify-between items-center">
                <p>Payment partners: bKash • Nagad • Rocket • Visa • Mastercard • Amex</p>
                <p class="mt-3 md:mt-0">Secure checkout powered by <span class="text-red-500 font-bold">SSL</span></p>
            </div>
        </div>
    </footer>

    <!-- CART DRAWER -->
    <div onclick="if(event.target.id === 'cart-drawer') toggleCart()" 
         id="cart-drawer"
         class="hidden fixed inset-0 bg-black/70 z-[9999] transition-opacity">
        
        <div onclick="event.stopImmediatePropagation()" 
             class="absolute right-0 top-0 h-full w-full max-w-md bg-white text-black shadow-2xl translate-x-full transition-transform flex flex-col">
            
            <div class="px-6 py-8 border-b flex justify-between items-center">
                <h2 class="text-3xl font-bold">Your Cart</h2>
                <i onclick="toggleCart()" class="fa-solid fa-xmark text-3xl cursor-pointer"></i>
            </div>
            
            <div id="cart-items" class="flex-1 p-6 overflow-auto space-y-6">
                <!-- JS populated -->
            </div>
            
            <div class="p-6 border-t mt-auto">
                <div class="flex justify-between text-xl mb-6">
                    <span class="font-medium">Subtotal</span>
                    <span id="cart-total" class="font-bold">৳0</span>
                </div>
                <button onclick="checkout()" 
                        class="w-full py-6 bg-black text-white text-xl font-bold rounded-3xl flex items-center justify-center gap-3">
                    PROCEED TO CHECKOUT
                    <i class="fa-solid fa-arrow-right"></i>
                </button>
                <p class="text-center text-xs text-gray-400 mt-4">or 4 interest-free payments of ৳XXX with</p>
            </div>
        </div>
    </div>

    <!-- LOGIN MODAL -->
    <div onclick="if(event.target.id === 'login-modal') hideLoginModal()" 
         id="login-modal"
         class="hidden fixed inset-0 bg-black/80 z-[10000] items-center justify-center">
        
        <div onclick="event.stopImmediatePropagation()" 
             class="bg-white text-black max-w-md w-full mx-4 rounded-3xl p-8">
            <h2 class="text-3xl font-bold mb-8 text-center">Welcome to BookemipreBd</h2>
            
            <div class="space-y-4">
                <button onclick="fakeLogin()" 
                        class="w-full py-5 border-2 border-black rounded-3xl text-xl font-semibold flex justify-center items-center">
                    Continue with Google
                </button>
                <button onclick="fakeLogin()" 
                        class="w-full py-5 border-2 border-black rounded-3xl text-xl font-semibold flex justify-center items-center">
                    Continue with Facebook
                </button>
                
                <div class="text-center text-sm my-4">OR</div>
                
                <input type="email" placeholder="Email or phone number" 
                       class="w-full px-6 py-5 border border-gray-300 rounded-3xl text-lg focus:outline-none">
                
                <button onclick="fakeLogin()" 
                        class="red-button w-full py-5 text-white text-xl font-bold rounded-3xl">
                    SIGN IN / REGISTER
                </button>
            </div>
            
            <div onclick="hideLoginModal()" class="text-center mt-8 text-sm text-red-500 cursor-pointer">Close</div>
        </div>
    </div>

    <script>
        // Tailwind script already loaded
        
        // Sample products (Books with red/black theme feel)
        let products = [
            {
                id: 1,
                title: "Atomic Habits",
                author: "James Clear",
                price: 389,
                originalPrice: 1299,
                category: "selfhelp",
                rating: 4.9,
                sold: "14k+",
                image: "📘"
            },
            {
                id: 2,
                title: "The Midnight Library",
                author: "Matt Haig",
                price: 599,
                originalPrice: 999,
                category: "fiction",
                rating: 4.8,
                sold: "9k+",
                image: "📕"
            },
            {
                id: 3,
                title: "দেবী • Debi",
                author: "Humayun Ahmed",
                price: 220,
                originalPrice: 350,
                category: "bangla",
                rating: 5,
                sold: "22k+",
                image: "🇧🇩"
            },
            {
                id: 4,
                title: "Rich Dad Poor Dad",
                author: "Robert Kiyosaki",
                price: 450,
                originalPrice: 850,
                category: "nonfiction",
                rating: 4.7,
                sold: "11k+",
                image: "📗"
            },
            {
                id: 5,
                title: "The Silent Patient",
                author: "Alex Michaelides",
                price: 699,
                originalPrice: 1199,
                category: "mystery",
                rating: 4.9,
                sold: "7k+",
                image: "📖"
            },
            {
                id: 6,
                title: "Harry Potter and the Sorcerer's Stone",
                author: "J.K. Rowling",
                price: 499,
                originalPrice: 799,
                category: "children",
                rating: 5,
                sold: "31k+",
                image: "⚡"
            },
            {
                id: 7,
                title: "বিজ্ঞানের বই • Bigyaner Boi",
                author: "Zafar Iqbal",
                price: 180,
                originalPrice: 280,
                category: "bangla",
                rating: 4.8,
                sold: "18k+",
                image: "🔬"
            },
            {
                id: 8,
                title: "How to Win Friends & Influence People",
                author: "Dale Carnegie",
                price: 399,
                originalPrice: 750,
                category: "selfhelp",
                rating: 4.6,
                sold: "12k+",
                image: "🤝"
            },
            {
                id: 9,
                title: "The Psychology of Money",
                author: "Morgan Housel",
                price: 550,
                originalPrice: 950,
                category: "nonfiction",
                rating: 4.9,
                sold: "8k+",
                image: "💰"
            },
            {
                id: 10,
                title: "It Ends With Us",
                author: "Colleen Hoover",
                price: 650,
                originalPrice: 1099,
                category: "fiction",
                rating: 4.5,
                sold: "15k+",
                image: "🌹"
            },
            {
                id: 11,
                title: "HSC Physics 1st Paper",
                author: "Local Publication",
                price: 320,
                originalPrice: 420,
                category: "academic",
                rating: 4.3,
                sold: "4k+",
                image: "📐"
            },
            {
                id: 12,
                title: "The Da Vinci Code",
                author: "Dan Brown",
                price: 450,
                originalPrice: 850,
                category: "mystery",
                rating: 4.7,
                sold: "6k+",
                image: "🖼️"
            }
        ]
        
        let cart = []
        
        // Render products
        function renderProducts(filteredProducts, containerId) {
            const container = document.getElementById(containerId)
            container.innerHTML = ''
            
            filteredProducts.forEach(product => {
                const discount = Math.round(((product.originalPrice - product.price) / product.originalPrice) * 100)
                
                const cardHTML = `
                <div class="product-card bg-white text-black rounded-3xl overflow-hidden shadow-lg">
                    <div class="h-40 bg-gradient-to-br from-red-100 to-black flex items-center justify-center text-7xl border-b-4 border-red-600">
                        ${product.image}
                    </div>
                    <div class="p-5">
                        <div class="flex justify-between items-start">
                            <div>
                                <h4 class="font-semibold text-lg leading-tight">${product.title}</h4>
                                <p class="text-gray-500 text-sm">${product.author}</p>
                            </div>
                            <div class="text-right">
                                <span class="text-xs font-bold bg-red-600 text-white px-3 py-1 rounded-2xl">${discount}% OFF</span>
                            </div>
                        </div>
                        
                        <div class="flex justify-between mt-4">
                            <div>
                                <span class="text-3xl font-bold">৳${product.price}</span>
                                <span class="text-xs line-through text-gray-400 ml-2">৳${product.originalPrice}</span>
                            </div>
                            
                            <div class="text-xs flex items-center">
                                ⭐ ${product.rating} 
                                <span class="ml-2 text-red-500">(${product.sold})</span>
                            </div>
                        </div>
                        
                        <div onclick="addToCart(${product.id}); event.stopImmediatePropagation()" 
                             class="red-button text-white mt-6 py-3 text-center font-semibold rounded-2xl cursor-pointer flex items-center justify-center gap-2 hover:scale-105">
                            <i class="fa-solid fa-cart-plus"></i>
                            ADD TO CART
                        </div>
                    </div>
                </div>`
                
                container.innerHTML += cardHTML
            })
            
            // If empty
            if (filteredProducts.length === 0) {
                container.innerHTML = `<div class="col-span-full text-center py-12 text-2xl text-gray-400">No books found in this category yet 😢</div>`
            }
        }
        
        // Add to cart
        function addToCart(id) {
            const product = products.find(p => p.id === id)
            if (!product) return
            
            const existing = cart.find(item => item.id === id)
            if (existing) {
                existing.quantity = (existing.quantity || 1) + 1
            } else {
                cart.push({...product, quantity: 1})
            }
            
            updateCartCount()
            showToast(`${product.title} added to cart!`)
        }
        
        // Quick add from hero
        function quickAddToCart(id) {
            addToCart(id)
            // Scroll to deals
            document.getElementById('deals').scrollIntoView({ behavior: 'smooth' })
        }
        
        function updateCartCount() {
            const count = cart.reduce((sum, item) => sum + (item.quantity || 1), 0)
            document.getElementById('cart-count').textContent = count
            document.getElementById('cart-count-header').textContent = count
        }
        
        // Render cart
        function renderCart() {
            const container = document.getElementById('cart-items')
            container.innerHTML = ''
            
            let total = 0
            
            if (cart.length === 0) {
                container.innerHTML = `
                <div class="flex flex-col items-center justify-center h-full text-center py-12">
                    <div class="text-8xl mb-6">🛒</div>
                    <h3 class="text-2xl font-semibold text-gray-400">Your cart is empty</h3>
                    <p class="text-gray-500 mt-3">Start adding some amazing books!</p>
                </div>`
                document.getElementById('cart-total').textContent = '৳0'
                return
            }
            
            cart.forEach((item, index) => {
                const itemTotal = item.price * (item.quantity || 1)
                total += itemTotal
                
                const itemHTML = `
                <div class="flex gap-4 border-b pb-6">
                    <div class="w-16 h-16 bg-red-100 rounded-2xl flex-shrink-0 flex items-center justify-center text-4xl">${item.image}</div>
                    <div class="flex-1">
                        <h4 class="font-semibold">${item.title}</h4>
                        <p class="text-sm text-gray-500">${item.author}</p>
                        <div class="flex justify-between items-end mt-2">
                            <div class="text-lg font-bold">৳${item.price} × ${item.quantity || 1}</div>
                            <div class="text-xl font-bold">৳${itemTotal}</div>
                        </div>
                        
                        <div class="flex justify-between text-xs mt-4">
                            <div onclick="changeCartQuantity(${index}, -1)" class="flex items-center cursor-pointer text-red-500">
                                <i class="fa-solid fa-minus mr-1"></i> Remove
                            </div>
                            <div class="flex items-center gap-4">
                                <button onclick="changeCartQuantity(${index}, -1)" class="w-7 h-7 border flex items-center justify-center rounded-lg">-</button>
                                <span class="font-semibold">${item.quantity || 1}</span>
                                <button onclick="changeCartQuantity(${index}, 1)" class="w-7 h-7 border flex items-center justify-center rounded-lg">+</button>
                            </div>
                        </div>
                    </div>
                </div>`
                container.innerHTML += itemHTML
            })
            
            document.getElementById('cart-total').innerHTML = `৳<span class="text-3xl">${total}</span>`
        }
        
        function changeCartQuantity(index, change) {
            const item = cart[index]
            let qty = (item.quantity || 1) + change
            if (qty < 1) {
                cart.splice(index, 1)
            } else {
                item.quantity = qty
            }
            renderCart()
            updateCartCount()
        }
        
        // Toggle cart
        function toggleCart() {
            const drawer = document.getElementById('cart-drawer')
            if (drawer.classList.contains('hidden')) {
                drawer.style.display = 'flex'
                setTimeout(() => {
                    drawer.querySelector('div').classList.remove('translate-x-full')
                }, 10)
                renderCart()
            } else {
                drawer.querySelector('div').classList.add('translate-x-full')
                setTimeout(() => {
                    drawer.style.display = 'none'
                }, 300)
            }
        }
        
        // Fake checkout
        function checkout() {
            if (cart.length === 0) return
            alert('🎉 Thank you! Your order has been placed. (This is a demo website)')
            cart = []
            updateCartCount()
            toggleCart()
        }
        
        // Filter by category
        function filterCategory(cat) {
            let filtered = products
            
            if (cat !== 'all') {
                filtered = products.filter(p => p.category === cat)
            }
            
            // Update active filter text
            const label = document.getElementById('active-filter')
            if (cat === 'all') label.textContent = ''
            else if (cat === 'bangla') label.textContent = 'বাংলা বই'
            else if (cat === 'fiction') label.textContent = 'Fiction'
            else if (cat === 'nonfiction') label.textContent = 'Non-Fiction'
            else if (cat === 'children') label.textContent = 'Kids'
            else if (cat === 'academic') label.textContent = 'Academic'
            else if (cat === 'mystery') label.textContent = 'Mystery'
            else if (cat === 'selfhelp') label.textContent = 'Self Help'
            
            renderProducts(filtered, 'products-grid')
            
            // Scroll to featured section
            document.getElementById('featured').scrollIntoView({ behavior: 'smooth' })
        }
        
        // Perform search
        function performSearch() {
            const query = document.getElementById('search-input').value.toLowerCase().trim()
            if (!query) {
                renderProducts(products, 'products-grid')
                return
            }
            
            const filtered = products.filter(p => 
                p.title.toLowerCase().includes(query) || 
                p.author.toLowerCase().includes(query)
            )
            
            document.getElementById('active-filter').innerHTML = `🔎 “${query}”`
            renderProducts(filtered, 'products-grid')
            document.getElementById('featured').scrollIntoView({ behavior: 'smooth' })
        }
        
        // Render deals and bestsellers (same products but different styling)
        function renderDealsAndBestsellers() {
            // Today's deals (heavily discounted)
            const dealsContainer = document.getElementById('deals-grid')
            dealsContainer.innerHTML = ''
            
            const dealItems = products.slice(0, 6)
            dealItems.forEach(product => {
                const discount = Math.round(((product.originalPrice - product.price) / product.originalPrice) * 100)
                const html = `
                <div onclick="addToCart(${product.id});" class="product-card cursor-pointer bg-white text-black rounded-3xl overflow-hidden">
                    <div class="bg-red-600 text-white text-xs font-bold absolute top-4 left-4 px-4 py-1 rounded-3xl z-10">${discount}% OFF</div>
                    <div class="h-36 flex items-center justify-center text-7xl">${product.image}</div>
                    <div class="px-4 pb-4">
                        <div class="font-semibold text-base">${product.title}</div>
                        <div class="text-xs text-gray-500">${product.author}</div>
                        <div class="mt-3 flex justify-between items-end">
                            <div class="text-2xl font-bold">৳${product.price}</div>
                            <button class="bg-red-600 text-white px-5 py-2 text-xs font-bold rounded-2xl">ADD</button>
                        </div>
                    </div>
                </div>`
                dealsContainer.innerHTML += html
            })
            
            // Bestsellers
            const bestContainer = document.getElementById('bestsellers-grid')
            bestContainer.innerHTML = ''
            
            const bestItems = products.slice(2, 8)
            bestItems.forEach(product => {
                const html = `
                <div onclick="addToCart(${product.id});" class="product-card cursor-pointer bg-white text-black rounded-3xl overflow-hidden flex flex-col">
                    <div class="flex-1 flex items-center justify-center text-6xl bg-gradient-to-br from-yellow-300 to-red-100">${product.image}</div>
                    <div class="p-4">
                        <div class="font-semibold">${product.title}</div>
                        <div class="text-xs text-gray-400">${product.author}</div>
                        <div class="text-red-600 text-sm mt-1">৳${product.price} • ${product.sold} sold</div>
                    </div>
                </div>`
                bestContainer.innerHTML += html
            })
        }
        
        // Toast notification
        function showToast(message) {
            const toast = document.createElement('div')
            toast.style.cssText = `position:fixed; bottom:30px; left:30px; background:#e50914; color:white; padding:16px 24px; border-radius:9999px; box-shadow:0 10px 15px -3px rgb(229 9 20); z-index:99999; display:flex; align-items:center; gap:12px;`
            toast.innerHTML = `
                <i class="fa-solid fa-check-circle"></i>
                ${message}
            `
            document.body.appendChild(toast)
            
            setTimeout(() => {
                toast.style.transform = 'translateY(100px)'
                toast.style.opacity = '0'
                setTimeout(() => toast.remove(), 400)
            }, 2800)
        }
        
        // Fake login
        function fakeLogin() {
            hideLoginModal()
            showToast('✅ Logged in successfully! Welcome back to BookemipreBd 🎉')
        }
        
        function showLoginModal() {
            document.getElementById('login-modal').style.display = 'flex'
        }
        
        function hideLoginModal() {
            document.getElementById('login-modal').style.display = 'none'
        }
        
        // Navigate helper
        function navigateToSection(id) {
            const el = document.getElementById(id)
            if (el) el.scrollIntoView({ behavior: 'smooth' })
        }
        
        // Initialize everything
        function initializeWebsite() {
            // Render all main product grids
            renderProducts(products, 'products-grid')
            renderDealsAndBestsellers()
            
            // Scroll progress bar
            window.addEventListener('scroll', () => {
                const scrollTop = window.scrollY
                const docHeight = document.documentElement.scrollHeight - document.documentElement.clientHeight
                const scrollPercent = (scrollTop / docHeight) * 100
                document.getElementById('scroll-progress').style.setProperty('--scroll', `${scrollPercent}%`)
            })
            
            console.log('%c✅ BookemipreBd e-commerce website ready! (Red & Black theme)', 'background:#e50914; color:white; padding:4px 8px; border-radius:4px')
            console.log('Copy this entire HTML into a file named index.html and open it in your browser.')
            console.log('It is a fully functional demo mimicking Amazon + Daraz with your exact branding.')
        }
        
        // Run when page loads
        window.onload = initializeWebsite
    </script>
</body>
</html>
