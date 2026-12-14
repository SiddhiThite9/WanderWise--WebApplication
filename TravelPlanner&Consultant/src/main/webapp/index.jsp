<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>WanderWise | Travel Planner & Consultant</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    color: #243746;
    background: #f4f8fb;
}

/* Navigation */

nav {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 20px 7%;
    background: white;
    box-shadow: 0 3px 15px rgba(0, 0, 0, 0.08);
}

.logo {
    font-size: 26px;
    font-weight: bold;
    color: #087e8b;
}

nav a {
    text-decoration: none;
    color: #243746;
    margin-left: 22px;
    font-weight: bold;
}

nav a:hover {
    color: #087e8b;
}

/* Hero Section */

.hero {
    min-height: 480px;
    display: flex;
    align-items: center;
    padding: 70px 8%;
    color: white;

    background:
        linear-gradient(
            rgba(10, 40, 60, 0.68),
            rgba(10, 40, 60, 0.68)
        ),
        url("https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=1600&q=85")
        center/cover no-repeat;
}

.hero h1 {
    font-size: 50px;
    line-height: 1.2;
    margin-bottom: 20px;
}

.hero p {
    font-size: 18px;
    line-height: 1.8;
    margin-bottom: 28px;
    max-width: 650px;
}

.hero-btn {
    display: inline-block;
    background: #ffbd39;
    color: #17324d;
    padding: 14px 24px;
    border-radius: 8px;
    text-decoration: none;
    font-weight: bold;
}

.hero-btn:hover {
    background: #f5ad18;
}

/* Explore Destinations Section */

.explore-destinations {
    padding: 30px 8%;
    background: #ffffff;
}

.explore-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 15px;
    margin-bottom: 18px;
}

.explore-heading h2 {
    color: #17324d;
    font-size: 25px;
    margin-bottom: 6px;
}

.explore-heading p {
    color: #687985;
    font-size: 14px;
}

/* Slider Arrows */

.destination-arrows {
    display: flex;
    gap: 8px;
    flex-shrink: 0;
}

.destination-arrows button {
    width: 36px;
    height: 36px;
    border: none;
    border-radius: 50%;
    background: #087e8b;
    color: white;
    cursor: pointer;
    font-size: 16px;
    transition: background 0.3s;
}

.destination-arrows button:hover {
    background: #075d66;
}

/* Horizontal Destination Slider */

.destination-slider {
    display: flex;
    gap: 16px;
    overflow-x: auto;
    scroll-behavior: smooth;
    scroll-snap-type: x mandatory;
    scrollbar-width: none;
    padding: 2px 1px 8px;
}

.destination-slider::-webkit-scrollbar {
    display: none;
}

/* Destination Cards */

.destination-item {
    flex: 0 0 calc((100% - 48px) / 4);
    min-width: 145px;
    height: 165px;
    position: relative;
    overflow: hidden;
    border-radius: 11px;
    scroll-snap-align: start;
    box-shadow: 0 3px 10px rgba(0, 0, 0, 0.12);
}

.destination-item img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    display: block;
    transition: transform 0.35s ease;
}

.destination-item:hover img {
    transform: scale(1.06);
}

/* Destination Name and Description */

.destination-overlay {
    position: absolute;
    inset: 0;
    display: flex;
    flex-direction: column;
    justify-content: flex-end;
    align-items: flex-start;
    padding: 12px;
    color: white;

    background: linear-gradient(
        transparent 10%,
        rgba(0, 0, 0, 0.85)
    );
}

.destination-overlay h3 {
    font-size: 19px;
    margin-bottom: 6px;
}

.destination-overlay p {
    font-size: 11px;
    line-height: 1.4;
    color: white;
    margin: 0;
}

/* Services Section */

.services {
    padding: 65px 8%;
    text-align: center;
}

.services h2 {
    font-size: 34px;
    margin-bottom: 12px;
    color: #17324d;
}

.subtitle {
    color: #687985;
    margin-bottom: 38px;
}

.cards {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 30px;
    max-width: 1000px;
    margin: auto;
}

.card {
    background: white;
    padding: 35px 28px;
    border-radius: 16px;
    box-shadow: 0 7px 25px rgba(0, 0, 0, 0.08);
    transition: transform 0.25s;
}

.card:hover {
    transform: translateY(-5px);
}

.icon {
    font-size: 48px;
    margin-bottom: 18px;
}

.card h3 {
    color: #087e8b;
    font-size: 24px;
    margin-bottom: 15px;
}

.card p {
    color: #687985;
    line-height: 1.7;
    margin-bottom: 25px;
}

.card-btn {
    display: inline-block;
    padding: 12px 22px;
    background: #087e8b;
    color: white;
    border-radius: 8px;
    text-decoration: none;
    font-weight: bold;
}

.card-btn:hover {
    background: #075d66;
}

/* About Section */

.about {
    padding: 55px 10%;
    text-align: center;
    background: #e5f4f6;
}

.about h2 {
    margin-bottom: 18px;
    font-size: 30px;
    color: #17324d;
}

.about p {
    max-width: 800px;
    margin: auto;
    line-height: 1.8;
    color: #52656f;
}

/* Footer */

footer {
    text-align: center;
    background: #17324d;
    color: white;
    padding: 22px;
    line-height: 1.8;
}

/* Responsive Design */

@media (max-width: 1000px) {
    .destination-item {
        flex-basis: calc((100% - 32px) / 3);
    }
}

@media (max-width: 700px) {
    nav {
        flex-direction: column;
        gap: 18px;
    }

    nav a {
        margin: 0 7px;
        display: inline-block;
        padding: 5px 0;
    }

    .hero {
        min-height: 400px;
        padding: 50px 7%;
    }

    .hero h1 {
        font-size: 36px;
    }

    .hero p {
        font-size: 16px;
    }

    .destination-item {
        flex-basis: 44%;
        height: 150px;
    }

    .cards {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 450px) {
    .explore-destinations {
        padding: 25px 5%;
    }

    .explore-heading h2 {
        font-size: 21px;
    }

    .explore-heading p {
        font-size: 12px;
    }

    .destination-item {
        flex-basis: 75%;
    }

    .destination-arrows button {
        width: 32px;
        height: 32px;
    }
}
</style>
</head>

<body>

<!-- Navigation -->

<nav>
    <div class="logo">✈ WanderWise</div>

    <div>
        <a href="index.jsp">Home</a>

        <a href="#services">Services</a>

        <a href="#about">About Us</a>

        <a href="${pageContext.request.contextPath}/MyBookingServlet">
            My Bookings
        </a>

        

        <a href="${pageContext.request.contextPath}/LogoutServlet"
           onclick="return confirm('Are you sure you want to logout?');">
            🚪 Logout
        </a>
    </div>
</nav>

<!-- Hero Section -->

<section class="hero">
    <div class="hero-content">

        <h1>Your Journey Begins Here.</h1>

        <p>
            Discover beautiful destinations, organize your trips,
            and explore flight options with WanderWise.
            Your next adventure starts here!
        </p>

        <a href="#services" class="hero-btn">
            Explore Our Services →
        </a>

    </div>
</section>

<!-- Explore Destinations -->

<section class="explore-destinations" id="destinations">

    <div class="explore-heading">

        <div>
            <h2>Explore Destinations 🌍</h2>
            <p>Discover beautiful places for your next adventure.</p>
        </div>

        <div class="destination-arrows">

            <button type="button"
                    onclick="slideDestination(-1)"
                    aria-label="Previous destinations">
                &#10094;
            </button>

            <button type="button"
                    onclick="slideDestination(1)"
                    aria-label="Next destinations">
                &#10095;
            </button>

        </div>

    </div>

    <div class="destination-slider" id="destinationSlider">

        <!-- Goa -->

        <div class="destination-item">

            <img
                src="https://images.unsplash.com/photo-1512343879784-a960bf40e7f2?auto=format&fit=crop&w=400&q=75"
                alt="Goa beach">

            <div class="destination-overlay">
                <h3>Goa</h3>

                <p>
                    Golden beaches, vibrant nightlife,
                    and beautiful sunsets.
                </p>
            </div>

        </div>

        <!-- Manali -->

        <div class="destination-item">

            <img
                src="https://images.unsplash.com/photo-1626621341517-bbf3d9990a23?auto=format&fit=crop&w=400&q=75"
                alt="Manali mountains">

            <div class="destination-overlay">
                <h3>Manali</h3>

                <p>
                    Snow-capped mountains, scenic valleys,
                    and peaceful escapes.
                </p>
            </div>

        </div>

        <!-- Kerala -->

        <div class="destination-item">

            <img
                src="https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?auto=format&fit=crop&w=400&q=75"
                alt="Kerala greenery">

            <div class="destination-overlay">
                <h3>Kerala</h3>

                <p>
                    Lush greenery, tranquil backwaters,
                    and relaxing houseboats.
                </p>
            </div>

        </div>

        <!-- Jaipur -->

        <div class="destination-item">

            <img
                src="https://images.unsplash.com/photo-1599661046827-dacff0c0f09a?auto=format&fit=crop&w=400&q=75"
                alt="Jaipur architecture">

            <div class="destination-overlay">
                <h3>Jaipur</h3>

                <p>
                    Royal palaces, historic forts,
                    and colourful markets.
                </p>
            </div>

        </div>

        <!-- Mumbai -->

        <div class="destination-item">

            <img
                src="https://images.unsplash.com/photo-1570168007204-dfb528c6958f?auto=format&fit=crop&w=400&q=75"
                alt="Mumbai city">

            <div class="destination-overlay">
                <h3>Mumbai</h3>

                <p>
                    A lively city with iconic landmarks
                    and beautiful coastal views.
                </p>
            </div>

        </div>

        <!-- Dubai -->

        <div class="destination-item">

            <img
                src="https://images.unsplash.com/photo-1512453979798-5ea266f8880c?auto=format&fit=crop&w=400&q=75"
                alt="Dubai skyline">

            <div class="destination-overlay">
                <h3>Dubai</h3>

                <p>
                    Modern skyscrapers, luxury shopping,
                    and desert adventures.
                </p>
            </div>

        </div>

    </div>

</section>

<!-- Main Services -->

<section class="services" id="services">

    <h2>Where Would You Like to Go?</h2>

    <p class="subtitle">
        Choose a service to start planning your next adventure.
    </p>

    <div class="cards">

        <!-- Flight Booking Card -->

        <div class="card">

            <div class="icon">✈️</div>

            <h3>Book a Flight</h3>

            <p>
                Enter your departure city, destination, travel dates,
                and passenger details to submit your flight request.
            </p>

            <a href="FlightBooking.jsp" class="card-btn">
                Book a Flight →
            </a>

        </div>

        <!-- Travel Planning Card -->

        <div class="card">

            <div class="icon">🗺️</div>

            <h3>Plan Your Travel</h3>

            <p>
                Create a personalized travel plan based on your
                destination, budget, trip duration, and preferences.
            </p>

            <a href="TravelRequest.html" class="card-btn">
                Plan My Trip →
            </a>

        </div>

    </div>

</section>

<!-- About Us -->

<section class="about" id="about">


    <p>
        WanderWise is a Travel Planner and Consultant System designed
        to make organizing journeys easier. Users can submit flight
        requests and create travel plans according to their budget,
        destination, and preferences.
    </p>

</section>

<!-- Footer -->

<footer>

    <p>
        © 2026 WanderWise | Travel Planner & Consultant System
    </p>

    <p>
        Explore More. Travel Better. ✈️
    </p>

</footer>

<!-- Destination Slider Script -->

<script>
function slideDestination(direction) {

    const slider = document.getElementById("destinationSlider");

    const card = slider.querySelector(".destination-item");

    if (card) {

        const gap = 16;

        slider.scrollBy({
            left: direction * (card.offsetWidth + gap),
            behavior: "smooth"
        });

    }
}
</script>

</body>
</html>