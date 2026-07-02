 <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
           <a class="navbar-brand" href="{{ route('frontend.index') }}">
    @if($gs && $gs->logo)
        {{-- ডাটাবেসে লোগো থাকলে সেটি দেখাবে --}}
        <img src="{{ asset('assets/images/logo/'.$gs->logo) }}" alt="ক্রিয়েটিভ ডিজাইন" style="height: 40px;">
    @else
        {{-- লোগো না থাকলে আইকন এবং নাম দেখাবে --}}
        <i class="fas fa-laptop-code"></i> {{ __('ক্রিয়েটিভ ডিজাইন') }}
    @endif
</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto align-items-center">
                    <li class="nav-item"><a class="nav-link" href="{{ route('frontend.index') }}">হোম</a></li>
					<li class="nav-item has-submenu">
    <a class="nav-link" href="#">সম্পর্কে <i class="fas fa-angle-down submenu-arrow"></i></a>
    <ul class="submenu">
        <li><a href="{{ URL::to('/about') }}">আমাদের সম্পর্কে</a></li>
        <li><a href="{{ URL::to('/service') }}">আমাদের সার্ভিস</a></li>
		<li><a href="{{ URL::to('/themes') }}">আমাদের প্রোডাক্ট</a></li>
        <li><a href="{{ URL::to('/portfolio') }}">আমাদের পোর্টফলিও</a></li>
        <li><a href="{{ URL::to('/priceing') }}">ওয়েব সাইট প্যাকেজ</a></li>
		<li><a href="{{ URL::to('/team') }}">আমাদের টিম</a></li>
    </ul>
</li>
					
	<style>
/* মেইন মেন্যু আইটেম */
.has-submenu {
    position: relative;
}

/* সাব-মেন্যু ডিজাইন (শুরুতে হাইড থাকবে) */
.submenu {
    position: absolute;
    top: 100%;
    left: 0;
    min-width: 200px;
    background: #fff;
    list-style: none;
    padding: 10px 0;
    margin: 0;
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
    display: none; /* হাইড করে রাখা */
    z-index: 999;
    border-radius: 5px;
}

/* সাব-মেন্যু এর লিঙ্ক ডিজাইন */
.submenu li a {
    padding: 8px 20px;
    display: block;
    color: #333;
    text-decoration: none;
    transition: 0.3s;
}

/* হোভার করলে কালার চেঞ্জ হবে */
.submenu li a:hover {
    background: #f8f9fa;
    color: #2d3274;
    padding-left: 25px;
}

/* মেইন মেন্যুতে মাউস ধরলে সাব-মেন্যু শো করবে */
.has-submenu:hover .submenu {
    display: block;
}	
</style>					
          

   
<li class="nav-item">
    <a class="nav-link" href="{{ URL::to('/domain-search') }}">ডোমেন</a>
</li>

<li class="nav-item has-submenu">
    <a class="nav-link" href="#">হোস্টিং <i class="fas fa-angle-down"></i></a>
    <ul class="submenu border-0 shadow">
        <li>
            <a href="{{ route('front.hosting.category', 'Shared') }}">
                <i class="fas fa-server me-2 text-info"></i> শেয়ার্ড হোস্টিং
            </a>
        </li>
        <li>
            <a href="{{ route('front.hosting.category', 'Reseller') }}">
                <i class="fas fa-users-cog me-2 text-success"></i> রিসেলার হোস্টিং
            </a>
        </li>
        <li>
            <a href="{{ route('front.hosting.category', 'VPS') }}">
                <i class="fas fa-cloud me-2 text-warning"></i> ভিপিএস হোস্টিং
            </a>
        </li>
    </ul>
</li>


	 
                     <li class="nav-item"><a class="nav-link" href="{{ URL::to('/contact') }}">যোগাযোগ</a></li>
          
		  
		  <li class="nav-item dropdown ms-2">
    <a class="nav-link dropdown-toggle d-flex align-items-center gap-2" href="#" id="langDropdown" role="button" data-bs-toggle="dropdown" aria-expanded="false" style="color: inherit; font-weight: 500;">
        <i class="fas fa-language" style="font-size: 1.1rem;"></i>
        <span>ভাষা</span>
    </a>
    
    <ul class="dropdown-menu dropdown-menu-end shadow border-0 mt-2" aria-labelledby="langDropdown">
        <li>
            <a class="dropdown-item d-flex align-items-center py-2" href="javascript:void(0)" onclick="changeLanguage('bn')">
                <img src="https://flagcdn.com/w20/bd.png" alt="BD" class="me-2" style="width: 18px;"> 
                বাংলা
            </a>
        </li>
        <li>
            <a class="dropdown-item d-flex align-items-center py-2" href="javascript:void(0)" onclick="changeLanguage('en')">
                <img src="https://flagcdn.com/w20/us.png" alt="US" class="me-2" style="width: 18px;"> 
                English
            </a>
        </li>
    </ul>
</li>

<div id="google_translate_element" style="display:none;"></div>
		  
		<style>
/* ১. গুগল টপ বার হাইড করার জন্য শক্তিশালী কোড */
iframe.goog-te-banner-frame, 
.goog-te-banner-frame, 
iframe[name="goog-te-banner-frame"] {
    display: none !important;
    visibility: hidden !important;
    height: 0 !important;
    width: 0 !important;
    opacity: 0 !important;
    pointer-events: none !important;
}

/* ২. বডি যেন নিচে নেমে না যায় (ফিক্স) */
body {
    top: 0px !important; 
    position: static !important; 
    margin-top: 0px !important;
}

/* ৩. মাউস নিলে পপআপ/টুলটিপ হাইড করা */
.goog-tooltip, 
.goog-tooltip:hover {
    display: none !important;
}

/* ৪. টেক্সট হাইলাইট বা নীল বর্ডার রিমুভ */
.goog-text-highlight {
    background-color: transparent !important;
    border: none !important; 
    box-shadow: none !important;
}

/* ৫. গুগল লোগো বা গ্যাজেট হাইড */
.goog-logo-link {
    display: none !important;
}
.goog-te-gadget {
    color: transparent !important;
    font-size: 0 !important;
}

/* ৬. গুগল ট্রান্সলেট উইজেট সম্পূর্ণ হাইড */
#google_translate_element,
.goog-te-combo,
.goog-te-menu-value,
.goog-te-menu-frame,
.goog-te-balloon-frame {
    display: none !important;
    visibility: hidden !important;
    opacity: 0 !important;
}

/* ৭. স্কিপট্রান্সলেট ক্লাস সব হাইড */
.skiptranslate {
    display: none !important;
    visibility: hidden !important;
}

/* ৮. গুগল ট্রান্সলেট বার সম্পূর্ণ রিমুভ */
body > .skiptranslate,
body > .goog-te-banner-frame {
    display: none !important;
}
</style>		
		  
		  <li class="nav-item">
    @auth
        {{-- ইউজার লগইন থাকলে ড্যাশবোর্ড বাটন দেখাবে --}}
        <a class="btn btn-custom ms-2" href="{{ route('user.dashboard') }}">
            <i class="fas fa-user-circle me-1"></i> ড্যাশবোর্ড
        </a>
    @else
        {{-- লগইন না থাকলে লগইন বাটন দেখাবে --}}
        <a class="btn btn-custom ms-2" href="{{ route('login') }}">
            লগইন
        </a>
    @endauth
</li>
                </ul>
            </div>
        </div>
    </nav>
