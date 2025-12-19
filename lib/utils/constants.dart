

const kMiscellaneousType = "MISCELLANEOUS_TYPE";
const kPrivacyPolicy = 1;
const kTermsCondition = 2;
const kReturnPolicy = 3;
const kAboutUs = 4;
const kTopSelling = "TopSeller";
const kNewArrivals = "Fresh";
const kTrending = "Trending";
const kType = "Type";
const kFrom = "kFrom";
const kAiRecommendation = "kAiRecommendation";
const kOrder = "Order";
const kSample = "Sample";
const kCategory = "Category";
const kSubCategory = "SubCategory";
const kIsBuyNow = "IsBuyNow";
const kIsCancelled = "IsCancelled";
const kAccount = "kAccount";
const kVariantId = "kVariantId";
const kData = "DATA";
const kRechargeWallet = "rechargeWallet";
const kRating = "Rating";
const kCategoryTitle = "CategoryTitle";
const kSubCategoryTitle = "SubCategoryTitle";
const kCategoryId = "CategoryId";
const kSellerId = "kSellerId";
const kRequirementId = "kRequirementId";
const kBidId = "kBidId";
const kProductId = "ProductId";
const kOrderId = "kOrderId";
const kDestination = "kDestination";
const kLastLocation = "kLastLocation";
const kDriverId = "kDriverId";
const kPlaceOrder = "kPlaceOrder";
const kAddressId = "kAddressId";
const kAmount = "kAmount";
const kIsSuccess = "kIsSuccess";
const kSubCategoryId = "SubCategoryId";
const kSubSubCategoryId = "SubSubCategoryId";
const kHome = "Home";
const kStudent = "Student";
const kStaff = "Staff";
const kFaculty = "Faculty";
const kProductDetailsHtml = """



<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Details</title>
    <style>
        body {
            font-family: Arial, sans-serif;
        }
        .container {
            max-width: 500px;
        }
        .info-grid {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            margin-bottom: 20px;
        }
        .info-item {
            flex: 1 1 45%;
        }
        .info-item strong {
            display: block;
            font-size: 0.9em;
            color: #333;
        }
        .info-item span {
            display: flex;
            align-items: center;
            font-size: 0.9em;
            color: #555;
        }
        .info-item span .icon {
            width: 14px;
            height: 14px;
            background-color: #555;
            color: white;
            display: inline-block;
            border-radius: 50%;
            text-align: center;
            font-size: 10px;
            margin-left: 4px;
        }
        h2 {
            font-size: 1.2em;
            color: #333;
            margin-top: 20px;
        }
        p, ul {
            margin: 10px 0;
            color: #555;
        }
        ul {
            padding-left: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="info-grid">
            <div class="info-item">
                <strong>Preference</strong>
                <span>Dermatologically tested<span class="icon">i</span></span>
            </div>
            <div class="info-item">
                <strong>Concern</strong>
                <span>Moisturising<span class="icon">i</span></span>
            </div>
            <div class="info-item">
                <strong>Key Ingredient</strong>
                <span>Vitamin E<span class="icon">i</span></span>
            </div>
            <div class="info-item">
                <strong>Skin Type</strong>
                <span>Dry<span class="icon">i</span></span>
            </div>
        </div>

        <h2>Product details</h2>
        <p>This antioxidant helps protect the skin from environmental damage and supports skin repair. It also helps to lock in moisture.</p>

        <h2>Special Features</h2>
        <ul>
            <li>Formulated to penetrate deeply into the skin, providing long-lasting moisture for very dry skin.</li>
            <li>Helps restore and maintain the skin’s natural moisture barrier.</li>
            <li>Rich in fatty acids and vitamins, almond oil provides intense nourishment and helps to soothe and soften dry skin.</li>
            <li>Designed to absorb quickly into the skin without leaving a sticky or greasy residue, making it suitable for daily use.</li>
        </ul>

        <h2>How to Apply</h2>
        <p>Apply the body milk after showering or bathing when your skin is damp, which helps lock in moisture.</p>
        <p>Massage the body milk into your skin using circular motions. Focus on areas that are particularly dry, such as elbows, knees, and heels.</p>

        <h2>Net Weight</h2>
        <p>400 ml</p>

        <h2>Ingredients</h2>
        <p>Almond Oil, Vitamin E (Tocopherol), Glycerin, Cetearyl Alcohol, Cetyl Alcohol, Glyceryl Stearate/Caprylic Triglyceride, Dimethicone, Shea Butter, Fragrance, Phenoxyethanol</p>
    </div>
</body>
</html>

""";