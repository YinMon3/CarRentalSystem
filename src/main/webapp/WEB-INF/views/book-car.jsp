<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book a Car - GoRide</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --color-bg: #090e24;
            --color-surface: #131a35;
            --color-surface-hover: #1e264a;
            --color-primary: #3b82f6;
            --color-primary-hover: #2563eb;
            --color-accent: #10b981;
            --color-text-primary: #f8fafc;
            --color-text-secondary: #94a3b8;
            --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            --font-family: 'Outfit', sans-serif;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: var(--font-family);
        }

        body {
            background-color: var(--color-bg);
            background-image: 
                radial-gradient(at 0% 0%, rgba(59, 130, 246, 0.15) 0px, transparent 50%),
                radial-gradient(at 100% 100%, rgba(16, 185, 129, 0.08) 0px, transparent 50%);
            color: var(--color-text-primary);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* Navbar Styling */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 1.25rem 3rem;
            background: rgba(19, 26, 53, 0.7);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.05);
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .navbar .logo {
            font-size: 1.8rem;
            font-weight: 700;
            letter-spacing: -0.025em;
            color: #fff;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .navbar .logo span {
            color: var(--color-primary);
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 2rem;
        }

        .nav-links a {
            color: var(--color-text-secondary);
            font-weight: 500;
            text-decoration: none;
            transition: var(--transition);
        }

        .nav-links a:hover {
            color: var(--color-text-primary);
        }

        .btn-logout {
            background: transparent;
            border: 1px solid rgba(255, 255, 255, 0.1);
            color: var(--color-text-primary);
            padding: 0.5rem 1.25rem;
            border-radius: 9999px;
            font-weight: 600;
            cursor: pointer;
            transition: var(--transition);
        }

        .btn-logout:hover {
            background: rgba(239, 68, 68, 0.1);
            border-color: rgba(239, 68, 68, 0.3);
            color: #ef4444;
        }

        /* Booking Container */
        .container {
            max-width: 800px;
            margin: 3rem auto;
            padding: 0 2rem;
            width: 100%;
        }

        .panel {
            background: var(--color-surface);
            border: 1px solid rgba(255, 255, 255, 0.03);
            border-radius: 18px;
            padding: 2.5rem;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.2);
        }

        h2 {
            font-size: 2rem;
            font-weight: 700;
            margin-bottom: 1.5rem;
            text-align: center;
        }

        /* Car Preview Card */
        .car-preview {
            background: rgba(255, 255, 255, 0.02);
            border: 1px solid rgba(255, 255, 255, 0.05);
            border-radius: 12px;
            padding: 1.25rem;
            margin-bottom: 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .car-info h3 {
            font-size: 1.25rem;
            font-weight: 600;
            margin-bottom: 0.25rem;
        }

        .car-info p {
            color: var(--color-text-secondary);
            font-size: 0.95rem;
        }

        .car-rate {
            text-align: right;
        }

        .car-rate .price {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--color-accent);
        }

        .car-rate .label {
            font-size: 0.8rem;
            color: var(--color-text-secondary);
        }

        /* Form */
        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 500;
            color: var(--color-text-secondary);
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .form-group input {
            width: 100%;
            padding: 0.85rem 1rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            background: rgba(255, 255, 255, 0.05);
            color: #fff;
            font-size: 1rem;
            transition: var(--transition);
        }

        .form-group input:focus {
            outline: none;
            border-color: var(--color-primary);
            background: rgba(255, 255, 255, 0.08);
            box-shadow: 0 0 0 4px var(--border-glow);
        }

        .divider {
            border: 0;
            height: 1px;
            background: rgba(255, 255, 255, 0.05);
            margin: 2rem 0;
        }

        .section-subtitle {
            font-size: 1.2rem;
            font-weight: 600;
            margin-bottom: 1.25rem;
            color: var(--color-text-primary);
        }

        .btn-submit {
            display: block;
            width: 100%;
            background: var(--color-primary);
            color: #fff;
            padding: 1rem;
            border: none;
            border-radius: 12px;
            font-weight: 700;
            font-size: 1.1rem;
            cursor: pointer;
            transition: var(--transition);
            margin-top: 2rem;
        }

        .btn-submit:hover {
            background: var(--color-primary-hover);
            transform: translateY(-2px);
        }
        .input-group-row {
            display: flex;
            gap: 0.5rem;
        }

        .form-group select {
            width: 100%;
            padding: 0.85rem 1rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 12px;
            background: rgba(255, 255, 255, 0.05);
            color: #fff;
            font-size: 1rem;
            transition: var(--transition);
            cursor: pointer;
        }

        .form-group select option {
            background: var(--color-surface);
            color: #fff;
        }

        .form-group select:focus {
            outline: none;
            border-color: var(--color-primary);
            background: rgba(255, 255, 255, 0.08);
        }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="${pageContext.request.contextPath}/" class="logo">
            Go<span>Ride</span>
        </a>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/dashboard">Dashboard</a>
            <a href="${pageContext.request.contextPath}/my-rentals">My Rentals</a>
            <form action="${pageContext.request.contextPath}/logout" method="post" style="display:inline;">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                <button type="submit" class="btn-logout">Logout</button>
            </form>
        </div>
    </nav>

    <div class="container">
        <div class="panel">
            <h2>Reserve Your Ride</h2>
            
            <!-- Car Details Preview -->
            <div class="car-preview">
                <div class="car-info">
                    <h3><c:out value="${car.brand} ${car.model}"/></h3>
                    <p>Year: <c:out value="${car.year}"/> | Seats: <c:out value="${car.seats}"/></p>
                </div>
                <div class="car-rate">
                    <div class="price"><c:out value="${car.rentalRate}"/> MMK</div>
                    <div class="label">Per Day</div>
                </div>
            </div>

            <form action="${pageContext.request.contextPath}/book" method="post">
                <!-- Hidden inputs -->
                <input type="hidden" name="carId" value="${car.carID}"/>
                
                <div class="form-group">
                    <label>Start Date</label>
                    <input type="date" name="startDate" id="startDate" required>
                </div>
                <div class="form-group">
                    <label>End Date</label>
                    <input type="date" name="endDate" id="endDate" required>
                </div>
                
                <div class="divider"></div>
                
                <div class="section-subtitle">Complete Profile Information</div>
                <p style="color: var(--color-text-secondary); font-size: 0.9rem; margin-bottom: 1.5rem;">
                    If this is your first booking, please provide the details below to complete your rental profile.
                </p>
                
                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="name" value="${customer.name}">
                </div>
                <div class="form-group">
                    <label>Phone Number</label>
                    <input type="text" name="phone" value="${customer.phone}">
                </div>
                <div class="form-group">
                    <label>License No.</label>
                    <div class="input-group-row">
                        <select id="licenseClassSelect" style="flex: 1.2; min-width: 100px;">
                            <option value="ခ">ခ (B)</option>
                            <option value="သ">သ (L)</option>
                            <option value="က၁">က-၁ (A-1)</option>
                            <option value="က">က (A)</option>
                            <option value="ဂ">ဂ (C)</option>
                            <option value="ဃ">ဃ (D)</option>
                            <option value="င">င (E)</option>
                            <option value="ဌ">ဌ</option>
                            <option value="IDP">IDP</option>
                        </select>
                        <input type="text" id="licenseNumberInput" placeholder="12345" style="flex: 1.5;" maxlength="5" pattern="\d{5}" title="Please enter exactly 5 digits" required>
                        <span style="align-self: center; color: var(--color-text-secondary); font-size: 1.2rem; font-weight: bold;">/</span>
                        <input type="text" id="licenseYearInput" placeholder="18" style="flex: 0.8;" maxlength="2" pattern="\d{2}" title="Please enter exactly 2 digits" required>
                    </div>
                    <input type="hidden" name="licenseNo" id="licenseNoHidden" value="${customer.licenseNo}">
                </div>
                <div class="form-group">
                    <label>NRC Card</label>
                    <div class="input-group-row" style="margin-bottom: 0.5rem;">
                        <select id="nrcStateSelect" style="flex: 1; min-width: 70px;"></select>
                        <select id="nrcTownshipSelect" style="flex: 2; min-width: 120px;"></select>
                        <select id="nrcTypeSelect" style="flex: 1; min-width: 70px;">
                            <option value="N">N</option>
                            <option value="P">P</option>
                            <option value="T">T</option>
                            <option value="E">E</option>
                        </select>
                    </div>
                    <input type="text" id="nrcNumberInput" placeholder="e.g. 123456" pattern="\d{6}" maxlength="6" title="Please enter exactly 6 digits" required style="margin-top: 0.25rem;">
                    <input type="hidden" name="nrc" id="nrcHidden" value="${customer.nrc}">
                </div>
                <div class="form-group">
                    <label>Address</label>
                    <input type="text" name="address" value="${customer.address}">
                </div>

                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                <button type="submit" class="btn-submit">Confirm Reservation</button>
            </form>
        </div>
    </div>

    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const today = new Date().toISOString().split('T')[0];
            document.getElementById('startDate').min = today;
            document.getElementById('endDate').min = today;

            // License fields
            const licenseClassSelect = document.getElementById('licenseClassSelect');
            const licenseNumberInput = document.getElementById('licenseNumberInput');
            const licenseYearInput = document.getElementById('licenseYearInput');
            const licenseNoHidden = document.getElementById('licenseNoHidden');

            function updateLicense() {
                const prefix = licenseClassSelect.value;
                const number = licenseNumberInput.value.trim();
                const year = licenseYearInput.value.trim();
                if (number && year) {
                    licenseNoHidden.value = prefix + '/' + number + '/' + year;
                } else {
                    licenseNoHidden.value = '';
                }
            }

            licenseClassSelect.addEventListener('change', updateLicense);
            
            licenseNumberInput.addEventListener('input', (e) => {
                e.target.value = e.target.value.replace(/\D/g, '');
                if (e.target.value.length > 5) {
                    e.target.value = e.target.value.slice(0, 5);
                }
                updateLicense();
            });

            licenseYearInput.addEventListener('input', (e) => {
                e.target.value = e.target.value.replace(/\D/g, '');
                if (e.target.value.length > 2) {
                    e.target.value = e.target.value.slice(0, 2);
                }
                updateLicense();
            });

            // Parse initial license value
            const initialLicense = licenseNoHidden.value;
            if (initialLicense) {
                const parts = initialLicense.split('/');
                if (parts.length >= 3) {
                    const parsedPrefix = parts[0];
                    const parsedNumber = parts[1];
                    const parsedYear = parts[2];
                    const option = Array.from(licenseClassSelect.options).find(opt => opt.value === parsedPrefix);
                    if (option) {
                        licenseClassSelect.value = parsedPrefix;
                        licenseNumberInput.value = parsedNumber;
                        licenseYearInput.value = parsedYear;
                    } else {
                        licenseNumberInput.value = parsedNumber;
                        licenseYearInput.value = parsedYear;
                    }
                } else if (parts.length === 2) {
                    const parsedPrefix = parts[0];
                    const parsedNumber = parts[1];
                    const option = Array.from(licenseClassSelect.options).find(opt => opt.value === parsedPrefix);
                    if (option) {
                        licenseClassSelect.value = parsedPrefix;
                        const subParts = parsedNumber.split(/[-/]/);
                        if (subParts.length === 2) {
                            licenseNumberInput.value = subParts[0];
                            licenseYearInput.value = subParts[1];
                        } else {
                            licenseNumberInput.value = parsedNumber;
                        }
                    } else {
                        licenseNumberInput.value = initialLicense;
                    }
                } else {
                    licenseNumberInput.value = initialLicense;
                }
            }

            // NRC fields
            const nrcStateSelect = document.getElementById('nrcStateSelect');
            const nrcTownshipSelect = document.getElementById('nrcTownshipSelect');
            const nrcTypeSelect = document.getElementById('nrcTypeSelect');
            const nrcNumberInput = document.getElementById('nrcNumberInput');
            const nrcHidden = document.getElementById('nrcHidden');

            let nrcData = [];

            // Populate State dropdown
            for (let i = 1; i <= 14; i++) {
                const opt = document.createElement('option');
                opt.value = i;
                opt.textContent = i ;
                nrcStateSelect.appendChild(opt);
            }

            function updateNrc() {
                const state = nrcStateSelect.value;
                const township = nrcTownshipSelect.value;
                const type = nrcTypeSelect.value.toLowerCase();
                const number = nrcNumberInput.value.trim();
                if (state && township && type && number) {
                    nrcHidden.value = state + '/' + township + '/' + type + '/' + number;
                } else {
                    nrcHidden.value = '';
                }
            }

            nrcStateSelect.addEventListener('change', () => {
                populateTownships();
                updateNrc();
            });
            nrcTownshipSelect.addEventListener('change', updateNrc);
            nrcTypeSelect.addEventListener('change', updateNrc);
            
            nrcNumberInput.addEventListener('input', (e) => {
                // Keep only numeric characters
                e.target.value = e.target.value.replace(/\D/g, '');
                updateNrc();
            });

            function populateTownships(selectedTownship = null) {
                const selectedState = nrcStateSelect.value;
                nrcTownshipSelect.innerHTML = '';
                
                const filtered = nrcData.filter(item => item.nrc_code === selectedState);
                filtered.sort((a, b) => a.name_en.localeCompare(b.name_en));

                filtered.forEach(item => {
                    const opt = document.createElement('option');
                    const val = item.name_en.toLowerCase();
                    opt.value = val;
                    opt.textContent = item.name_en + ' (' + item.name_mm.split(' ')[0].replace(/[()]/g, '') + ')';
                    nrcTownshipSelect.appendChild(opt);
                });

                if (selectedTownship) {
                    nrcTownshipSelect.value = selectedTownship.toLowerCase();
                }
                updateNrc();
            }

            // Load nrc.json
            fetch('${pageContext.request.contextPath}/nrc.json')
                .then(response => response.json())
                .then(json => {
                    nrcData = json.data;
                    
                    // Parse initial NRC value
                    const initialNrc = nrcHidden.value;
                    let parsedState = '13';
                    let parsedTownship = null;
                    let parsedType = 'N';
                    let parsedNumber = '';

                    if (initialNrc) {
                        const parts = initialNrc.split('/');
                        if (parts.length >= 4) {
                            parsedState = parts[0];
                            parsedTownship = parts[1];
                            parsedType = parts[2].toUpperCase();
                            parsedNumber = parts[3];
                        } else {
                            const match = initialNrc.match(/^(\d+)\/([A-Za-z]+)\(([A-Za-z]+)\)(\d+)$/);
                            if (match) {
                                parsedState = match[1];
                                parsedTownship = match[2];
                                parsedType = match[3].toUpperCase();
                                parsedNumber = match[4];
                            } else {
                                parsedNumber = initialNrc;
                            }
                        }
                    }

                    nrcStateSelect.value = parsedState;
                    populateTownships(parsedTownship);
                    nrcTypeSelect.value = parsedType;
                    nrcNumberInput.value = parsedNumber;
                    updateNrc();
                })
                .catch(err => console.error('Error loading NRC data:', err));
        });
    </script>
</body>
</html>
