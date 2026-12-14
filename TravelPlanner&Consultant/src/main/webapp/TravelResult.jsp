<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Your Travel Plan | WanderWise</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #e8f0ff, #e0f7f4);
            min-height: 100vh;
            padding: 35px 15px;
            color: #1e293b;
        }

        .container {
            max-width: 760px;
            margin: 0 auto;
            background: #ffffff;
            border-radius: 22px;
            overflow: hidden;
            box-shadow: 0 15px 45px rgba(15, 40, 75, 0.13);
        }

        .header {
            background: linear-gradient(135deg, #102a43, #176b87);
            color: white;
            text-align: center;
            padding: 38px 25px;
        }

        .header .icon {
            font-size: 48px;
            margin-bottom: 12px;
        }

        .header h1 {
            font-size: 29px;
            margin-bottom: 10px;
        }

        .header p {
            font-size: 14px;
            color: #dbeafe;
            line-height: 1.7;
        }

        .content {
            padding: 30px;
        }

        .success {
            text-align: center;
            background: #ecfdf5;
            color: #047857;
            padding: 13px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 25px;
        }

        .section-title {
            font-size: 20px;
            color: #102a43;
            margin-bottom: 7px;
        }

        .section-subtitle {
            color: #64748b;
            font-size: 13px;
            margin-bottom: 22px;
        }

        .destination-card {
            background: linear-gradient(135deg, #176b87, #159e9a);
            color: white;
            padding: 24px;
            border-radius: 15px;
            margin-bottom: 25px;
        }

        .destination-card .label {
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            opacity: 0.85;
            margin-bottom: 8px;
        }

        .destination-card h2 {
            font-size: 27px;
            overflow-wrap: anywhere;
        }

        .destination-card .trip-type {
            display: inline-block;
            margin-top: 15px;
            background: rgba(255, 255, 255, 0.18);
            padding: 7px 13px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .details-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 15px;
            margin-bottom: 25px;
        }

        .detail-card {
            background: #f8fafc;
            border: 1px solid #e5edf5;
            border-radius: 12px;
            padding: 19px;
            min-width: 0;
        }

        .detail-card .detail-icon {
            font-size: 23px;
            margin-bottom: 12px;
        }

        .detail-card .detail-label {
            color: #64748b;
            font-size: 12px;
            margin-bottom: 7px;
        }

        .detail-card .detail-value {
            color: #102a43;
            font-size: 19px;
            font-weight: 700;
            overflow-wrap: anywhere;
        }

        .budget-card {
            border: 1px solid #b9eee0;
            background: #f0fdf9;
            padding: 24px;
            border-radius: 15px;
            text-align: center;
            margin-bottom: 25px;
        }

        .budget-card .budget-label {
            color: #047857;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .budget-card .budget-value {
            font-size: 27px;
            color: #065f46;
            font-weight: 800;
            overflow-wrap: anywhere;
        }

        .budget-card .budget-note {
            font-size: 12px;
            color: #64748b;
            margin-top: 10px;
            line-height: 1.6;
        }

        .actions {
            display: flex;
            justify-content: center;
            gap: 12px;
            flex-wrap: wrap;
            margin-top: 10px;
        }

        .btn {
            display: inline-block;
            padding: 13px 20px;
            border-radius: 9px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 700;
            text-align: center;
            transition: 0.2s;
        }

        .btn-primary {
            background: linear-gradient(135deg, #176b87, #159e9a);
            color: white;
        }

        .btn-secondary {
            background: #edf4fa;
            color: #176b87;
            border: 1px solid #d6e5ef;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 7px 18px rgba(15, 40, 75, 0.12);
        }

        .footer {
            text-align: center;
            padding: 18px;
            background: #f8fafc;
            border-top: 1px solid #edf2f7;
            color: #64748b;
            font-size: 12px;
        }

        @media (max-width: 520px) {
            body {
                padding: 15px 10px;
            }

            .header {
                padding: 28px 18px;
            }

            .header h1 {
                font-size: 24px;
            }

            .content {
                padding: 20px 16px;
            }

            .details-grid {
                gap: 10px;
            }

            .detail-card {
                padding: 14px;
            }

            .detail-card .detail-value {
                font-size: 17px;
            }

            .budget-card .budget-value {
                font-size: 23px;
            }

            .btn {
                width: 100%;
            }

            .actions {
                flex-direction: column;
            }
        }
    </style>
</head>

<body>

    <div class="container">

        <div class="header">
            <div class="icon">✈️</div>
            <h1>Your Travel Plan</h1>
            <p>Your next adventure is taking shape!<br>
               Here's a summary of your personalized travel plan.</p>
        </div>

        <div class="content">

            <div class="success">
                ✓ Your travel plan has been generated!
            </div>

            <h2 class="section-title">Trip Overview</h2>

            <p class="section-subtitle">
                Review your destination and travel preferences below.
            </p>

            <div class="destination-card">
                <div class="label">Your Destination</div>

                <h2>${destination}</h2>

                <div class="trip-type">
                    ${travelType} Trip
                </div>
            </div>

            <div class="details-grid">

                <div class="detail-card">
                    <div class="detail-icon">👤</div>
                    <div class="detail-label">Traveller Name</div>
                    <div class="detail-value">${name}</div>
                </div>

                <div class="detail-card">
                    <div class="detail-icon">👥</div>
                    <div class="detail-label">Number of Travellers</div>
                    <div class="detail-value">${travellers}</div>
                </div>

                <div class="detail-card">
                    <div class="detail-icon">📅</div>
                    <div class="detail-label">Trip Duration</div>
                    <div class="detail-value">${days} Days</div>
                </div>

                <div class="detail-card">
                    <div class="detail-icon">🏷️</div>
                    <div class="detail-label">Travel Type</div>
                    <div class="detail-value">${travelType}</div>
                </div>

            </div>

            <div class="budget-card">

                <div class="budget-label">💰 YOUR TOTAL BUDGET</div>

                <div class="budget-value">
                    ₹${budget}
                </div>

                <div class="budget-note">
                    Estimated trip cost based on your travel plan
                </div>

                <hr style="border: 0; border-top: 1px solid #b9eee0; margin: 20px 0;">

                <div class="budget-label">ESTIMATED TRAVEL COST</div>

                <div class="budget-value">
                    ₹${estimatedCost}
                </div>

            </div>

            <div class="actions">

                <a href="TravelRequest.html" class="btn btn-primary">
                    + Create Another Plan
                </a>

                <a href="index.jsp" class="btn btn-secondary">
                    ← Back to Dashboard
                </a>

            </div>

        </div>

        <div class="footer">
            © WanderWise | Your Journey, Our Passion ✨
        </div>

    </div>

</body>
</html>