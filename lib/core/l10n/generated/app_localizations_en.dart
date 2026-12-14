// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'ETMAM';

  @override
  String get splashTagline =>
      'Business opportunities in Saudi Arabia and Kuwait';

  @override
  String get welcomeTitle => 'Every business opportunity\nin one place';

  @override
  String get welcomeSubtitle =>
      'Buy, sell and rent projects, bid on opportunities, and request financing directly.';

  @override
  String get categorySaleProjects => 'Projects for sale';

  @override
  String get categoryRent => 'Rent & transfer';

  @override
  String get categoryAuction => 'Live bidding';

  @override
  String get categoryFinancing => 'Financing solutions';

  @override
  String get createAccount => 'Create account';

  @override
  String get login => 'Log in';

  @override
  String get browseAsGuest => 'Browse as guest';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get loginSubtitle =>
      'Log in with your phone number and we\'ll text you a code';

  @override
  String get phone => 'Phone number';

  @override
  String get password => 'Password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get genericError => 'Something went wrong, try again';

  @override
  String get home => 'Home';

  @override
  String get profile => 'Profile';

  @override
  String get comingSoon => 'Under construction';

  @override
  String get continueAction => 'Continue';

  @override
  String stepOf(int current, int total) {
    return '$current / $total';
  }

  @override
  String get accountTypeTitle => 'Choose your account type';

  @override
  String get accountTypeSubtitle =>
      'Pick the type that fits your business. You can change it later.';

  @override
  String get accountTypeRecommended => 'Recommended';

  @override
  String get accountTypeChangeLater =>
      'You can change your account type anytime from settings';

  @override
  String get accountTypeSellerBuyer => 'Seller / Buyer';

  @override
  String get accountTypeSellerBuyerDesc =>
      'List your project, bid, and buy ready opportunities';

  @override
  String get accountTypeFinancier => 'Financing';

  @override
  String get accountTypeFinancierDesc =>
      'Find clients for your bank or company';

  @override
  String get accountTypeVisitor => 'Visitor';

  @override
  String get accountTypeVisitorDesc =>
      'Browse projects and bids without signing up';

  @override
  String get accountTypeBusiness => 'Agents, distributors & products';

  @override
  String get accountTypeBusinessDesc =>
      'Show your agency, distribution services or wholesale products';

  @override
  String get accountTypeSaudiFactory => 'Saudi factories';

  @override
  String get accountTypeSaudiFactoryDesc =>
      'Show your factory and products to traders in Kuwait';

  @override
  String get registerTitle => 'Create account';

  @override
  String get registerSubtitle => 'Just 4 details and you\'re ready';

  @override
  String get addPhoto => 'Add your photo';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get photoHint => 'Optional · builds buyers\' trust';

  @override
  String get fullName => 'Full name';

  @override
  String get fullNameHint => 'Enter your full name';

  @override
  String get country => 'Country';

  @override
  String get selectCountry => 'Select country';

  @override
  String get city => 'City';

  @override
  String get choose => 'Choose';

  @override
  String get cityRequired => 'Select your city';

  @override
  String get passwordHint => 'At least 8 characters';

  @override
  String get bio => 'About you (optional)';

  @override
  String get bioHint =>
      'Two lines about you: your field and what you\'re looking for';

  @override
  String get termsPrefix => 'I agree to the ';

  @override
  String get termsAndConditions => 'Terms & Conditions';

  @override
  String get termsAnd => ' and ';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsRequired => 'You need to accept the terms to continue';

  @override
  String get registerLaterNote =>
      'You\'ll complete the rest of your details from «Account verification». When you post your first ad, we\'ll only ask for your name.';

  @override
  String get haveAccount => 'Have an account?  ';

  @override
  String get loginLink => 'Log in';

  @override
  String get createAccountAction => 'Create account';

  @override
  String get registerSuccessTitle => 'Your account is ready\non ETMAM';

  @override
  String registerSuccessBody(String name) {
    return 'Welcome $name! Browse all opportunities now. When you post or bid, we\'ll ask you to complete your details.';
  }

  @override
  String get startNow => 'Start now';

  @override
  String get change => 'Change';

  @override
  String get confirm => 'Confirm';

  @override
  String get showMore => '+ More';

  @override
  String get showLess => 'Less';

  @override
  String get businessKindTitle => 'What\'s your business?';

  @override
  String get businessKindSubtitle => 'Pick one so we prepare the right steps';

  @override
  String get kindAgency => 'Agency';

  @override
  String get kindAgencyDesc => 'You hold an exclusive agency or a brand';

  @override
  String get kindDistributor => 'Distributor';

  @override
  String get kindDistributorDesc =>
      'A distribution company covering regions and channels';

  @override
  String get kindProducts => 'Wholesale products';

  @override
  String get kindProductsDesc => 'A factory or supplier selling in bulk';

  @override
  String get businessTitleAgency => 'Create agency account';

  @override
  String get businessTitleDistributor => 'Create distributor account';

  @override
  String get businessTitleProducts => 'Create products account';

  @override
  String get businessTitleFactory => 'Create factory account';

  @override
  String stepProgress(int current, int total, String title) {
    return 'Step $current of $total · $title';
  }

  @override
  String nextTo(String title) {
    return 'Next · $title';
  }

  @override
  String get stepAgencyPerson => 'Agency representative';

  @override
  String get stepResponsiblePerson => 'Responsible person';

  @override
  String get stepAgencyCompany => 'Agency details';

  @override
  String get stepDistributorCompany => 'Distribution company';

  @override
  String get stepProductsCompany => 'Factory / supplier';

  @override
  String get stepFactoryCompany => 'Factory details';

  @override
  String get stepOperations => 'Operational capacity';

  @override
  String get stepVerification => 'Verification';

  @override
  String get stepVerificationOptional => 'Verification (optional)';

  @override
  String get sectionAccountData => 'Account details';

  @override
  String get sectionAgencyPersonSub =>
      'The agency representative who manages the account';

  @override
  String get sectionDistributorPersonSub =>
      'The person managing the distribution account';

  @override
  String get sectionProductsPersonSub =>
      'The person managing the products account';

  @override
  String get sectionFactoryPersonSub =>
      'The person managing the factory account';

  @override
  String get agencyPhoto => 'Your photo';

  @override
  String get agencyPhotoHint => 'The agency representative\'s own photo';

  @override
  String get agencyRepName => 'Representative\'s full name';

  @override
  String get personNameHelper => 'Name of the person managing the account';

  @override
  String get jobTitle => 'Job title';

  @override
  String get jobTitleRequired => 'Choose a job title';

  @override
  String get phoneWhatsapp => 'Phone number (WhatsApp)';

  @override
  String get phoneOtpHelper => 'Required for OTP activation and to reach you';

  @override
  String get sectionDistributorCompany => 'Distribution company details';

  @override
  String get sectionAgencyCompanySub => 'Company details shown on your cards';

  @override
  String get sectionDistributorCompanySub =>
      'Details shown to factories and agencies';

  @override
  String get sectionProductsCompanySub => 'For bulk and wholesale selling';

  @override
  String get sectionFactoryCompanySub => 'Shown to traders in Kuwait';

  @override
  String get companyLogo => 'Company logo';

  @override
  String get uploadCompanyLogo => 'Upload company logo';

  @override
  String get companyLogoHintAgency =>
      'Boosts your cards\' credibility · PNG or JPG';

  @override
  String get companyLogoHintDistributor =>
      'Shown on your card to factories · PNG or JPG';

  @override
  String get factoryLogoOptional => 'Factory or company logo · optional';

  @override
  String get uploadLogo => 'Upload logo';

  @override
  String get logoOptionalHint => 'Optional at sign up · PNG or JPG';

  @override
  String get logoUploaded => 'Logo uploaded';

  @override
  String get tapToChange => 'Tap to change';

  @override
  String get logoRequired => 'Upload the company logo';

  @override
  String get agencyCompanyName => 'Official company name';

  @override
  String get distributorCompanyName => 'Distribution company name';

  @override
  String get factoryCompanyName => 'Factory / company name';

  @override
  String get companyNameHint => 'Enter the official name';

  @override
  String get companyNameRequired => 'Enter the company name';

  @override
  String get brandName => 'Brand name · optional';

  @override
  String get brandNameHint => 'If the brand differs from the registered name';

  @override
  String get countryAndCity => 'Country and city';

  @override
  String get headquarters => 'Headquarters (country and city)';

  @override
  String get establishedYear => 'Founded / started in';

  @override
  String get establishedYearHint => 'e.g. 2015';

  @override
  String get establishedYearHelper =>
      'Gives factories and agencies instant trust';

  @override
  String get establishedYearInvalid => 'Enter a valid year';

  @override
  String get coverageAreas => 'Coverage areas';

  @override
  String get coverageHelper => 'You can pick more than one area';

  @override
  String get coverageRequired => 'Pick at least one area';

  @override
  String get sector => 'Sector';

  @override
  String get sectorProducts => 'Sector / product field';

  @override
  String get distributorSectors => 'Sectors you distribute in';

  @override
  String get industryType => 'Industry type';

  @override
  String get selectedSector => 'Selected sector';

  @override
  String get selectedIndustry => 'Selected industry';

  @override
  String sectorsSelectedCount(int count) {
    return '$count sectors selected';
  }

  @override
  String get chooseSector => 'Choose a sector';

  @override
  String get chooseSectors => 'Choose sectors';

  @override
  String get chooseIndustry => 'Choose an industry';

  @override
  String get sectorRequired => 'Choose a sector';

  @override
  String get industryRequired => 'Choose an industry';

  @override
  String get agencySectorHelper =>
      'One sector only, shown on your agency cards';

  @override
  String get singleSectorHelper => 'One sector only';

  @override
  String get multiSectorHelper => 'You can pick more than one sector';

  @override
  String get singleIndustryHelper => 'One industry only';

  @override
  String get sheetAgencySector => 'Choose your agency\'s sector';

  @override
  String get sheetDistributorSectors => 'Choose the sectors you distribute in';

  @override
  String get sheetProductsSector => 'Choose your products\' sector';

  @override
  String get sheetIndustry => 'Choose the industry';

  @override
  String get sheetSingleSectorSub =>
      'One sector only, you can change it later in settings';

  @override
  String get sheetMultiSectorSub => 'You can pick more than one sector';

  @override
  String get sheetIndustrySub =>
      'One industry only, you can change it later in settings';

  @override
  String get confirmSector => 'Confirm sector';

  @override
  String get confirmSectors => 'Confirm sectors';

  @override
  String get confirmIndustry => 'Confirm industry';

  @override
  String get supplierType => 'Supplier type';

  @override
  String get facilityType => 'Facility type';

  @override
  String get supplierTypeRequired => 'Choose a type';

  @override
  String get shippingScope => 'Supply / shipping scope';

  @override
  String get shippingHelper => 'You can pick more than one';

  @override
  String get shippingRequired => 'Pick at least one scope';

  @override
  String get sectionOperationsSub =>
      'Show factories how much you can distribute';

  @override
  String get fleetSize => 'Fleet size (vehicles)';

  @override
  String get fleetSizeHint => 'e.g. 18 vehicles';

  @override
  String get pointsOfSale => 'Points of sale covered';

  @override
  String get pointsOfSaleHint => 'e.g. 220 points of sale';

  @override
  String get numberRequired => 'Enter a number';

  @override
  String get channels => 'Distribution channels you cover';

  @override
  String get channelsHelper => 'You can pick more than one channel';

  @override
  String get channelsRequired => 'Pick at least one channel';

  @override
  String get sectionVerificationAgencySub =>
      'We verify your account so it gets the verified badge';

  @override
  String get sectionVerificationOptionalSub =>
      'Optional at sign up · to get the \"Verified\" badge';

  @override
  String get crNumber => 'Commercial registration number';

  @override
  String get crNumberHint => 'e.g. 1010 456 789';

  @override
  String get crNumberRequired => 'Enter the CR number';

  @override
  String get crFileAgency => 'CR copy or trademark registration certificate';

  @override
  String get crFileDistributor => 'CR copy (PDF / image)';

  @override
  String get crFileIndustrial => 'CR copy or industrial license (PDF / image)';

  @override
  String get uploadCrFile => 'Upload CR copy';

  @override
  String get crFileHint => 'PDF or image · max 10 MB';

  @override
  String get crFileRequired => 'Upload the CR copy';

  @override
  String get fileTooLarge =>
      'The file is larger than 10 MB, pick a smaller one';

  @override
  String fileUploadedMeta(String type, String size) {
    return '$type · $size · uploaded';
  }

  @override
  String get reviewNoteAgency =>
      'We review verification within 24 hours, then the agency account gets the verified badge.';

  @override
  String get reviewNoteDistributor =>
      'You can skip verification now and finish it later in settings, but the badge builds factories\' trust.';

  @override
  String get reviewNoteProducts =>
      'You can skip verification now and finish it later in settings, but the badge builds traders\' trust in your products.';

  @override
  String get reviewNoteFactory =>
      'You can skip verification now and finish it later in settings, but the badge builds Kuwaiti traders\' trust in your factory.';

  @override
  String get submitAgency => 'Create agency account';

  @override
  String get submitDistributor => 'Create distributor account';

  @override
  String get submitGeneric => 'Create account';

  @override
  String get skipVerification => 'Skip verification and create account';

  @override
  String get otpTitle => 'Verification code';

  @override
  String otpSentPhone(String account, String digits) {
    return 'We sent the $account activation code to your phone ending in $digits';
  }

  @override
  String otpSentWhatsapp(String account, String digits) {
    return 'We sent the $account activation code to your WhatsApp ending in $digits';
  }

  @override
  String get otpAccountAgency => 'agency account';

  @override
  String get otpAccountDistributor => 'distributor account';

  @override
  String get otpAccountProducts => 'products account';

  @override
  String get otpAccountFactory => 'factory account';

  @override
  String get otpStepAccount => '1 · Account';

  @override
  String get otpStepCode => '2 · Code';

  @override
  String get otpStepDone => '3 · Joined';

  @override
  String get otpEnterCode => 'Enter the code';

  @override
  String get otpResendIn => 'Didn\'t get it? You can resend in';

  @override
  String get otpResend => 'Didn\'t get it? Resend code';

  @override
  String get otpResent => 'We sent a new code';

  @override
  String get otpChangeNumber => 'Change number';

  @override
  String get joinTitle => 'Thanks for joining\nETMAM';

  @override
  String joinBodyAgency(String name, String company) {
    return 'Welcome $name, the agency account \"$company\" is ready. We\'ll review verification within 24 hours.';
  }

  @override
  String joinBodyDistributor(String name, String company) {
    return 'Welcome $name, the distributor account \"$company\" is ready to connect with factories and agencies.';
  }

  @override
  String joinBodyProducts(String name, String company) {
    return 'Welcome $name, \"$company\" is ready to show its products to wholesale traders.';
  }

  @override
  String joinBodyFactory(String name, String company) {
    return 'Welcome $name, \"$company\" is ready to reach traders in Kuwait.';
  }

  @override
  String get forgotSubtitle =>
      'Enter your phone number and we\'ll send you a verification code';

  @override
  String get resetStepPhone => '1 · Phone';

  @override
  String get resetStepPassword => '3 · New password';

  @override
  String get resetSmsNote => 'The code arrives by SMS on the same number';

  @override
  String get rememberedIt => 'Remembered it?  ';

  @override
  String get sendCode => 'Send code';

  @override
  String resetCodeSent(int length, String digits) {
    return 'We sent a $length-digit code to your number ending in $digits';
  }

  @override
  String get newPasswordTitle => 'New password';

  @override
  String get newPasswordSubtitle =>
      'Choose a strong password you haven\'t used before';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get passwordRuleLength => 'At least 8 characters';

  @override
  String get passwordRuleUpperDigit => 'An uppercase letter and a number';

  @override
  String get passwordRuleMatch => 'Both passwords match';

  @override
  String get savePassword => 'Save password';

  @override
  String get passwordChangedTitle => 'Password changed';

  @override
  String get passwordChangedBody => 'Log in now with your new password.';

  @override
  String homeGreeting(String name) {
    return 'Welcome, $name';
  }

  @override
  String get homeGreetingGuest => 'Welcome';

  @override
  String get homeSubtitle => 'What are you looking for today?';

  @override
  String get homeSearchHint => 'Search projects, auctions or listing number…';

  @override
  String get notifications => 'Notifications';

  @override
  String get search => 'Search';

  @override
  String get chooseCountry => 'Choose your country';

  @override
  String get addYourStory => 'Your story';

  @override
  String get seeAll => 'See all';

  @override
  String get categories => 'Categories';

  @override
  String get categorySales => 'Businesses for sale';

  @override
  String get categorySalesHint => 'Restaurants, shops, cafés';

  @override
  String get categoryPrivate => 'Private projects';

  @override
  String get categoryPrivateHint => 'Confidential, owner-approved';

  @override
  String get categoryRentals => 'Rent & transfer';

  @override
  String get categoryRentalsHint => 'Apartments, villas, offices';

  @override
  String get categoryAuctions => 'Live auctions';

  @override
  String get categoryAuctionsHint => 'Bid on projects';

  @override
  String get categoryFinance => 'Financing';

  @override
  String get categoryFinancingHint => 'Loans, installments, B2B';

  @override
  String get categorySold => 'Sold';

  @override
  String get categorySoldHint => 'Deals closed on ETMAM';

  @override
  String get categoryAgencies => 'Agencies & distribution';

  @override
  String get categoryAgenciesHint => 'Agencies, distributors, wholesale';

  @override
  String get categorySaudiIndustries => 'Saudi industries & products';

  @override
  String get categorySaudiIndustriesHint => 'Saudi factories supplying Kuwait';

  @override
  String get newTag => 'New';

  @override
  String endingSoonTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count auctions end within an hour!',
      one: '1 auction ends within an hour!',
    );
    return '$_temp0';
  }

  @override
  String get endingSoonSection => 'Ending soon';

  @override
  String get bidNow => 'Bid now';

  @override
  String get highestBid => 'Highest bid';

  @override
  String get unitHour => 'h';

  @override
  String get unitMinute => 'm';

  @override
  String get unitSecond => 's';

  @override
  String get allProjects => 'All projects';

  @override
  String get seeAllProjects => 'See all projects';

  @override
  String get filterAll => 'All';

  @override
  String get filterSale => 'For sale';

  @override
  String get filterPrivate => 'Private';

  @override
  String get filterRent => 'Rent';

  @override
  String get filterAuction => 'Auction';

  @override
  String get filterFinancing => 'Financing';

  @override
  String get filterSold => 'Sold';

  @override
  String get filterAgencies => 'Agencies';

  @override
  String get filterDistributors => 'Distributors';

  @override
  String get filterProducts => 'Products';

  @override
  String get filterSaudiFactories => 'Saudi factories';

  @override
  String get filterPrice => 'Price';

  @override
  String priceUnder(String amount) {
    return 'Under $amount';
  }

  @override
  String get badgeForSale => 'For sale';

  @override
  String get badgePrivate => 'Private';

  @override
  String get badgeFinancing => 'Financing';

  @override
  String get badgeAgency => 'Agency';

  @override
  String get badgeDistributor => 'Distributor';

  @override
  String get badgeProduct => 'Product';

  @override
  String get badgeFactory => 'Factory';

  @override
  String get priceOnRequest => 'Price on request';

  @override
  String lastBid(String amount) {
    return 'Last bid $amount';
  }

  @override
  String get perMonth => 'monthly';

  @override
  String get perYear => 'yearly';

  @override
  String get noListingsTitle => 'No listings match this filter';

  @override
  String get noListingsBody => 'Try another type or raise the price cap';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get retry => 'Try again';

  @override
  String get addYourListing => 'Add listing';

  @override
  String get myDeals => 'My deals';

  @override
  String get messages => 'Messages';

  @override
  String get listingDetails => 'Listing details';

  @override
  String get auctionDetails => 'Auction details';

  @override
  String get priceFilterTitle => 'Set a price cap';

  @override
  String get priceFilterSubtitle => 'The currency follows your country';

  @override
  String get priceLessThan => 'Less than';

  @override
  String get quickPicks => 'Quick';

  @override
  String get currency => 'Currency';

  @override
  String get applyFilter => 'Apply filter';

  @override
  String get clearFilter => 'Clear filter';

  @override
  String get more => 'More';

  @override
  String get close => 'Close';

  @override
  String get like => 'Like';

  @override
  String get viewListing => 'View listing';

  @override
  String get storyReplyHint => 'Reply to story…';

  @override
  String get storyReplySent => 'Reply sent';

  @override
  String get storyReport => 'Report story';

  @override
  String get storyReported => 'Thanks, we got your report';

  @override
  String get storyMute => 'Mute stories';

  @override
  String storyMuted(String name) {
    return 'You won\'t see $name\'s stories';
  }

  @override
  String get storyPublished => 'Your story is live 🎉';

  @override
  String get storyAddText => 'Text';

  @override
  String get storyTextHint => 'Say something about your listing…';

  @override
  String get storySticker => 'Sticker';

  @override
  String get storyLinkListing => 'Link a listing';

  @override
  String get storyLinkListingHint =>
      'Viewers can open the listing from your story';

  @override
  String get storyUnlinkListing => 'Remove link';

  @override
  String storyLinkedTo(String title) {
    return 'Linked to: $title';
  }

  @override
  String get storyMusic => 'Music';

  @override
  String get storyFromGallery => 'From gallery';

  @override
  String get storyAddImage => 'Add photo';

  @override
  String get storyPublishNow => 'Publish now →';

  @override
  String get storyPublishToStory => 'Share to story';

  @override
  String get financingTitle => 'Financing & solutions';

  @override
  String get financingIndividualsHint =>
      'Talk directly to individual financiers and bank reps';

  @override
  String get financingCompaniesHint =>
      'Firms that finance companies and projects';

  @override
  String get financingIndividualsTab => 'Individuals';

  @override
  String get financingCompaniesTab => 'Companies';

  @override
  String get searchFinanciersHint => 'Search by financier or bank…';

  @override
  String get searchCompaniesHint => 'Search by company or financing type…';

  @override
  String financiersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count financiers available',
      one: '1 financier available',
      zero: 'No financiers',
    );
    return '$_temp0';
  }

  @override
  String financingCompaniesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count financing firms',
      one: '1 financing firm',
      zero: 'No financing firms',
    );
    return '$_temp0';
  }

  @override
  String get financingViaBank => 'Bank';

  @override
  String get financingViaCompany => 'Company';

  @override
  String get financingIndividual => 'Individual';

  @override
  String get financingTagCompanies => 'Companies';

  @override
  String get advertiserDetails => 'Advertiser details';

  @override
  String get noFinanciersTitle => 'No advertisers found';

  @override
  String get noFinanciersBody =>
      'Try another keyword or change the country and city';

  @override
  String get resetFilter => 'Reset filter';

  @override
  String get filterAdvertisers => 'Filter advertisers';

  @override
  String get filterAdvertisersHint =>
      'Pick the country and city you want to browse';

  @override
  String get showAdvertisers => 'Show advertisers';

  @override
  String get allCities => 'All cities';

  @override
  String get clear => 'Clear';

  @override
  String get financingTypeLabel => 'Financing type';

  @override
  String get individualFinancing => 'Personal financing';

  @override
  String get companyFinancing => 'Business financing';

  @override
  String get financesVia => 'Finances through';

  @override
  String get employer => 'Employer';

  @override
  String get companySizes => 'Company sizes';

  @override
  String get license => 'License';

  @override
  String get phoneNumber => 'Phone';

  @override
  String get cityAndCountry => 'City & country';

  @override
  String get adDate => 'Posted on';

  @override
  String get adText => 'Ad text';

  @override
  String get contactViaChat => 'Chat';

  @override
  String get contactViaWhatsApp => 'WhatsApp';

  @override
  String financingWhatsAppMessage(String name) {
    return 'Hi $name, I saw your financing ad on ETMAM and I\'d like to ask.';
  }

  @override
  String get whatsAppUnavailable => 'Couldn\'t open WhatsApp on this device';

  @override
  String projectCategory(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'restaurant': 'Restaurants',
      'cafe': 'Cafés',
      'women_salon': 'Women\'s salons',
      'men_salon': 'Barbershops',
      'company': 'Companies',
      'factory': 'Factories',
      'shop': 'Shops',
      'jewelry': 'Jewelry',
      'chalet': 'Chalets',
      'project': 'Projects',
      'bakery': 'Bakeries',
      'kitchen': 'Kitchens',
      'central_kitchen': 'Central kitchens',
      'platform': 'Online platforms',
      'gym': 'Gyms',
      'flowers': 'Flowers',
      'perfumes': 'Perfume & incense',
      'office': 'Offices',
      'clinic': 'Clinics',
      'license': 'Trade licenses',
      'juice': 'Juice bars',
      'vacant_shop': 'Vacant shops',
      'clothes': 'Clothing',
      'grocery': 'Groceries',
      'sweets': 'Sweets',
      'contracting': 'Contracting',
      'carpentry': 'Carpentry',
      'health_institute': 'Health institutes',
      'produce': 'Fruit & veg',
      'refreshments': 'Refreshments',
      'electronics': 'Electronics',
      'animals': 'Animals',
      'distinctive_plates': 'Distinctive plates',
      'other': 'Other',
      'car_wash': 'Car wash',
      'cars': 'Cars',
    });
    return '$_temp0';
  }

  @override
  String projectCategoryShort(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'restaurant': 'Restaurants',
      'cafe': 'Cafés',
      'women_salon': 'Women\'s salons',
      'men_salon': 'Barbershops',
      'company': 'Companies',
      'factory': 'Factories',
      'shop': 'Shops',
      'jewelry': 'Jewelry',
      'chalet': 'Chalets',
      'project': 'Projects',
      'bakery': 'Bakeries',
      'kitchen': 'Kitchens',
      'central_kitchen': 'Central kitchens',
      'platform': 'Online platforms',
      'gym': 'Gyms',
      'flowers': 'Flowers',
      'perfumes': 'Perfume & incense',
      'office': 'Offices',
      'clinic': 'Clinics',
      'license': 'Trade licenses',
      'juice': 'Juice bars',
      'vacant_shop': 'Vacant shops',
      'clothes': 'Clothing',
      'grocery': 'Groceries',
      'sweets': 'Sweets',
      'contracting': 'Contracting',
      'carpentry': 'Carpentry',
      'health_institute': 'Health institutes',
      'produce': 'Fruit & veg',
      'refreshments': 'Refreshments',
      'electronics': 'Electronics',
      'animals': 'Animals',
      'distinctive_plates': 'Distinctive plates',
      'other': 'Other',
      'car_wash': 'Car wash',
      'cars': 'Cars',
    });
    return '$_temp0';
  }

  @override
  String projectsCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formatted projects',
      one: '1 project',
      zero: 'No projects',
    );
    return '$_temp0';
  }

  @override
  String projectsSectionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories',
      one: '1 category',
    );
    return '$_temp0';
  }

  @override
  String get allTypes => 'All types';

  @override
  String get projectsSearchHint => 'Search by name, city or ad number…';

  @override
  String get filter => 'Filter';

  @override
  String get sortBy => 'Sort';

  @override
  String get sortNewest => 'Newest';

  @override
  String get sortPriceLow => 'Lowest price';

  @override
  String get sortPriceHigh => 'Highest price';

  @override
  String get sortMostViewed => 'Most viewed';

  @override
  String get noProjectsTitle => 'No projects found';

  @override
  String get noProjectsBody => 'Try another word or loosen the filter';

  @override
  String get filterTitle => 'Filter';

  @override
  String get filterSubtitle => 'Pick what you need and we\'ll show the results';

  @override
  String get filterSections => 'Categories';

  @override
  String filterSectionsHint(int count) {
    return 'All categories ($count) · pick as many as you like';
  }

  @override
  String get filterCountryHint => 'Currency follows the country';

  @override
  String filterCitiesOf(String country) {
    return 'Cities in $country';
  }

  @override
  String get chooseCountryFirst => 'Pick a country first to see its cities';

  @override
  String priceCapLabel(String amount, String currency) {
    return 'Under $amount $currency';
  }

  @override
  String get priceCapOff => 'No price cap';

  @override
  String get priceCapHint =>
      'Price in the selected country\'s currency · tap ✎ to edit';

  @override
  String get editAmount => 'Edit amount';

  @override
  String get verifiedOnlyTitle => 'Verified advertisers only ✓';

  @override
  String get verifiedOnlyHint => 'Ads from ID and CR verified accounts';

  @override
  String showProjectsCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $formatted projects',
      one: 'Show 1 project',
      zero: 'No results',
    );
    return '$_temp0';
  }

  @override
  String get showResults => 'Show results';

  @override
  String get clearAll => 'Clear all';

  @override
  String get sellerSection => 'Advertiser';

  @override
  String verifiedMemberSince(String year) {
    return 'Verified · member since $year';
  }

  @override
  String memberSince(String year) {
    return 'Member since $year';
  }

  @override
  String get sellerProfile => 'Seller profile';

  @override
  String get chatWithSeller => 'Chat with the advertiser';

  @override
  String get adNumber => 'Ad number';

  @override
  String get viewsLabel => 'views';

  @override
  String get askingPrice => 'Asking price';

  @override
  String get negotiable => 'Negotiable';

  @override
  String get projectStatus => 'Project status';

  @override
  String get projectStage => 'Project stage';

  @override
  String get stageStopped => 'Stopped';

  @override
  String get stagePartial => 'Partly running';

  @override
  String get stageOperating => 'Running';

  @override
  String get offeredShare => 'Share offered';

  @override
  String shareFull(int percent) {
    return '$percent% · full sale';
  }

  @override
  String sharePartial(int percent) {
    return '$percent% · partial sale';
  }

  @override
  String get rentTitle => 'Rent & lease';

  @override
  String get annualRent => 'Annual rent';

  @override
  String get contractRemaining => 'Lease remaining';

  @override
  String get rentRemaining => 'Until the yearly rent ends';

  @override
  String get hostingTitle => 'Hosting & costs';

  @override
  String get hostingAnnual => 'Yearly server cost';

  @override
  String get prepaidSubscriptions => 'Prepaid subscriptions';

  @override
  String get hostingRemaining => 'Until hosting renewal';

  @override
  String monthsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months left',
      one: '1 month left',
      zero: 'Ended',
    );
    return '$_temp0';
  }

  @override
  String endsOn(String date) {
    return 'Ends $date';
  }

  @override
  String expiredOn(String date) {
    return 'Expired $date';
  }

  @override
  String paidMonths(int paid, int total) {
    return '$paid of $total months paid';
  }

  @override
  String get fullDescription => 'Full description';

  @override
  String get saleIncludes => 'The sale includes';

  @override
  String get saleReason => 'Reason for selling';

  @override
  String get licenses => 'Licenses';

  @override
  String get licenseActive => 'Valid';

  @override
  String get licenseInactive => 'Expired';

  @override
  String get attachedDocuments => 'Seller\'s documents';

  @override
  String filesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String get viewFile => 'View';

  @override
  String get documentImage => 'Image';

  @override
  String get mapLocation => 'Location on map';

  @override
  String get openInMaps => 'Open in Maps';

  @override
  String get reportAd => 'Report this ad';

  @override
  String get callAction => 'Call';

  @override
  String get whatsappAction => 'WhatsApp';

  @override
  String get chatAction => 'Chat';

  @override
  String get favoriteAdded => 'Added to favorites';

  @override
  String get favoriteRemoved => 'Removed from favorites';

  @override
  String get linkCopied => 'Ad link copied';

  @override
  String get share => 'Share';

  @override
  String get favorite => 'Favorite';

  @override
  String projectWhatsAppMessage(String title, String number) {
    return 'Hi, I saw your ad \"$title\" (#$number) on Etmam and I\'d like to ask about it.';
  }

  @override
  String get reportTitle => 'Why are you reporting this ad?';

  @override
  String get reportWrongInfo => 'Wrong information';

  @override
  String get reportDuplicate => 'Duplicate ad';

  @override
  String get reportSold => 'Already sold';

  @override
  String get reportScam => 'Scam or fraud';

  @override
  String get reportOtherReason => 'Something else';

  @override
  String get reportSent => 'Thanks, we got your report';

  @override
  String get sendReport => 'Send report';

  @override
  String get callUnavailable => 'Couldn\'t start the call';

  @override
  String get mapsUnavailable => 'Couldn\'t open Maps';

  @override
  String get documentUnavailable => 'The file isn\'t available yet';

  @override
  String get sortEndingSoon => 'Ending soon';

  @override
  String get endingSoonBadge => 'Ending soon';

  @override
  String get endingSoonFilterHint => 'Show auctions ending within 24 hours';

  @override
  String get auctionsTitle => 'Live auctions';

  @override
  String auctionsCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formatted live auctions',
      one: '1 live auction',
      zero: 'No live auctions',
    );
    return '$_temp0';
  }

  @override
  String get allSections => 'All categories';

  @override
  String get auctionsFilterTitle => 'Auction filter';

  @override
  String get auctionsFilterSubtitle =>
      'Pick a category, country and price to see live auctions';

  @override
  String showAuctionsCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $formatted auctions',
      one: 'Show 1 auction',
      zero: 'No results',
    );
    return '$_temp0';
  }

  @override
  String get noAuctionsTitle => 'No auctions found';

  @override
  String highestBidCaption(String currency) {
    return 'Top bid · $currency';
  }

  @override
  String get liveAuction => 'Live auction';

  @override
  String get currentBid => 'Current bid';

  @override
  String get auctionDetailsTitle => 'Auction details';

  @override
  String get auctionEndsIn => 'Auction ends in';

  @override
  String get auctionEnded => 'Auction ended';

  @override
  String get unitDay => 'day';

  @override
  String get unitHourFull => 'hour';

  @override
  String get unitMinuteFull => 'minute';

  @override
  String get unitSecondFull => 'second';

  @override
  String openingPrice(String amount) {
    return 'Opening price $amount';
  }

  @override
  String get minIncrement => 'Min increment';

  @override
  String get bidsCountLabel => 'Bids';

  @override
  String get biddersLabel => 'Bidders';

  @override
  String bidsCount(int count) {
    return '$count bids';
  }

  @override
  String biddersCount(int count) {
    return '$count bidders';
  }

  @override
  String get bidHistory => 'Bid history';

  @override
  String get topBid => 'Top';

  @override
  String get placeBid => 'Place your bid';

  @override
  String get currentBidTop => 'Current (top) bid';

  @override
  String get minAllowedIncrement => 'Minimum increment';

  @override
  String get minAllowedBid => 'Lowest bid you can place';

  @override
  String get yourBidAmount => 'Your bid';

  @override
  String bidHint(String amount) {
    return 'Your bid must beat the current one by at least $amount';
  }

  @override
  String bidTooLow(String amount) {
    return 'Too low. We can\'t accept a bid under $amount, raise it and try again';
  }

  @override
  String get bidValid => 'Looks good · your bid will be the highest';

  @override
  String get confirmBid => 'Confirm bid';

  @override
  String get bidCommitment =>
      'By confirming, you commit to buy if you win the auction';

  @override
  String get bidThanksTitle => 'Thanks for your bid!';

  @override
  String get bidThanksBody =>
      'Your bid is in and it\'s the highest right now. We\'ll tell you the moment someone outbids you.';

  @override
  String get yourBid => 'Your bid';

  @override
  String get done => 'Done';

  @override
  String get followAuction => 'Follow the auction';

  @override
  String bidderAnonymous(String number) {
    return 'Bidder $number';
  }

  @override
  String rentCategory(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'apartment': 'Apartments',
      'villa': 'Villas',
      'land': 'Land',
      'chalet': 'Chalets',
      'room': 'Rooms',
      'shop': 'Shops',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String rentDuration(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'daily': 'Daily',
      'monthly': 'Monthly',
      'yearly': 'Yearly',
      'other': '-',
    });
    return '$_temp0';
  }

  @override
  String rentUnit(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'daily': 'day',
      'nightly': 'night',
      'monthly': 'month',
      'yearly': 'year',
      'other': '-',
    });
    return '$_temp0';
  }

  @override
  String pricePer(String currency, String unit) {
    return '$currency / $unit';
  }

  @override
  String get rentalsTitle => 'Rentals';

  @override
  String rentalsCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formatted listings',
      one: '1 listing',
      zero: 'No listings',
    );
    return '$_temp0';
  }

  @override
  String get allRentSections => 'All rental categories';

  @override
  String get rentFilterTitle => 'Rental filter';

  @override
  String get rentFilterSubtitle =>
      'Pick a category, duration and price to see rentals';

  @override
  String get rentSections => 'Rental categories';

  @override
  String rentSectionsHint(int count) {
    return '$count categories · pick as many as you like';
  }

  @override
  String get rentDurations => 'Rental duration';

  @override
  String get rentDurationsHint => 'Pick as many as you like';

  @override
  String showRentalsCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $formatted listings',
      one: 'Show 1 listing',
      zero: 'No results',
    );
    return '$_temp0';
  }

  @override
  String get noRentalsTitle => 'No rentals found';

  @override
  String get rentPrice => 'Rent';

  @override
  String rentOptionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count options',
      one: '1 option',
    );
    return '$_temp0';
  }

  @override
  String get rentOptionsHint => 'Durations set by the advertiser';

  @override
  String get amenities => 'Amenities';

  @override
  String get rentTerms => 'Rental terms';

  @override
  String get rentBadge => 'Rent';

  @override
  String rentWhatsAppMessage(String title, String number) {
    return 'Hi, I saw your rental \"$title\" (#$number) on Etmam and I\'d like to ask about it.';
  }

  @override
  String get privateProjectsTitle => 'Private projects';

  @override
  String privateProjectsCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formatted private projects',
      one: '1 private project',
      zero: 'No private projects',
    );
    return '$_temp0';
  }

  @override
  String get privateFilterTitle => 'Private projects filter';

  @override
  String showPrivateCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $formatted private projects',
      one: 'Show 1 private project',
      zero: 'No results',
    );
    return '$_temp0';
  }

  @override
  String get soldTitle => 'Sold';

  @override
  String soldCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$formatted sold projects',
      one: '1 sold project',
      zero: 'No sold projects',
    );
    return '$_temp0';
  }

  @override
  String get soldFilterTitle => 'Sold projects filter';

  @override
  String showSoldCount(int count, String formatted) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Show $formatted sold projects',
      one: 'Show 1 sold project',
      zero: 'No results',
    );
    return '$_temp0';
  }

  @override
  String get privateBadge => 'Private project';

  @override
  String get soldBadge => 'Sold';

  @override
  String get soldSealCaption => 'SOLD · ETMAM';

  @override
  String soldPriceCaption(String currency) {
    return 'Sold for · $currency';
  }

  @override
  String get lockedPhotosTitle => 'Photos are locked';

  @override
  String get lockedPhotosBody => 'Contact the advertiser to see them';

  @override
  String get projectDescription => 'Project description';

  @override
  String get rememberMe => 'Remember me';

  @override
  String get noAccount => 'Don\'t have an account?  ';

  @override
  String get createNewAccountLink => 'Create a new account';

  @override
  String get sellerListingsTitle => 'Seller listings';

  @override
  String sellerLocation(String country, String city) {
    return '$country · $city';
  }

  @override
  String ratingsCountParen(int count) {
    return '($count reviews)';
  }

  @override
  String ratingsCount(int count) {
    return '$count reviews';
  }

  @override
  String get statActiveListings => 'Active listings';

  @override
  String get statCompletedDeals => 'Deals done';

  @override
  String get statHandovers => 'Handovers';

  @override
  String get chatWithSellerAction => 'Chat with seller';

  @override
  String get trustResponseRate => 'Response rate';

  @override
  String get trustResponseTime => 'Response time';

  @override
  String get trustIdentity => 'Seller identity';

  @override
  String get identityVerified => 'Verified';

  @override
  String get identityNotVerified => 'Not verified';

  @override
  String get responseWithinHour => 'Within an hour';

  @override
  String responseWithinHours(int hours) {
    return 'Within $hours hours';
  }

  @override
  String get responseWithinDay => 'Within a day';

  @override
  String get responseWithinDays => 'Within days';

  @override
  String get aboutSeller => 'About the seller';

  @override
  String sellerTabListings(int count) {
    return 'Listings ($count)';
  }

  @override
  String sellerTabSold(int count) {
    return 'Sold ($count)';
  }

  @override
  String get sellerTabReviews => 'Reviews';

  @override
  String kindCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get sellerKindAll => 'All';

  @override
  String get sellerKindSale => 'Sale';

  @override
  String get sellerKindAuction => 'Auction';

  @override
  String get sellerKindPrivate => 'Private';

  @override
  String get sellerKindRent => 'Rent';

  @override
  String viewAllListings(int count) {
    return 'View all listings ($count)';
  }

  @override
  String get rateSellerCta => 'Rate your deal with the seller';

  @override
  String get reportSeller => 'Report seller';

  @override
  String get reportSellerHint => 'Something wrong? Let us know';

  @override
  String get sellerNoListings => 'No listings here yet';

  @override
  String get sellerNoReviews => 'No reviews yet, be the first';

  @override
  String sortLabel(String sort) {
    return 'Sort: $sort ▾';
  }

  @override
  String listingsCount(int count) {
    return '$count listings';
  }

  @override
  String activeListingsCount(int count) {
    return '$count active listings';
  }

  @override
  String get loadingMore => 'Loading more…';

  @override
  String get follow => 'Follow';

  @override
  String get unfollow => 'Unfollow';

  @override
  String followingNow(String name) {
    return 'You are following $name';
  }

  @override
  String get followingNowBody => 'You will be notified about new projects';

  @override
  String unfollowedSeller(String name) {
    return 'You unfollowed $name';
  }

  @override
  String get undo => 'Undo';

  @override
  String get rateSellerTitle => 'Rate the seller';

  @override
  String aboutDeal(String title, String number) {
    return 'About: $title · #$number';
  }

  @override
  String get howWasDealing => 'How was your experience?';

  @override
  String ratingLabel(String label, int stars) {
    return '$label · $stars of 5';
  }

  @override
  String get ratingWord1 => 'Poor';

  @override
  String get ratingWord2 => 'Fair';

  @override
  String get ratingWord3 => 'Good';

  @override
  String get ratingWord4 => 'Very good';

  @override
  String get ratingWord5 => 'Excellent';

  @override
  String get pickStars => 'Pick a rating';

  @override
  String get whatDidYouLike => 'What did you like?';

  @override
  String get tagPoliteDealing => 'Polite';

  @override
  String get tagFastReply => 'Fast reply';

  @override
  String get tagAccurateInfo => 'Accurate info';

  @override
  String get tagPunctual => 'Punctual';

  @override
  String get tagCompletePapers => 'Complete papers';

  @override
  String get tagOther => 'Other';

  @override
  String get writeComment => 'Write a comment';

  @override
  String get commentHint => 'Tell us about your experience…';

  @override
  String get sendRating => 'Send review';

  @override
  String get ratingPublicNote =>
      'Your review shows with your name on the profile';

  @override
  String get ratingThanksTitle => 'Thanks for your review!';

  @override
  String get ratingThanksBody =>
      'Your review helps everyone deal with confidence on Etmam.';

  @override
  String get backToProfile => 'Back to profile';

  @override
  String charsCount(int count, int max) {
    return '$count / $max';
  }

  @override
  String get shareSellerTitle => 'Share seller profile';

  @override
  String get shareTelegram => 'Telegram';

  @override
  String get shareX => 'X';

  @override
  String get shareSnapchat => 'Snapchat';

  @override
  String get shareWhatsApp => 'WhatsApp';

  @override
  String get shareMore => 'More';

  @override
  String get shareEmail => 'Email';

  @override
  String get shareInstagram => 'Instagram';

  @override
  String get shareMessages => 'Messages';

  @override
  String get copyLink => 'Copy link';

  @override
  String get profileLinkCopied => 'Profile link copied';

  @override
  String get profileQrTitle => 'Profile QR code';

  @override
  String get profileQrHint => 'Scan it with the camera to open the profile';

  @override
  String shareSellerMessage(String name, String link) {
    return 'Check out $name on Etmam: $link';
  }

  @override
  String get shareAppUnavailable =>
      'App not available, we copied the link instead';

  @override
  String reportChooseReason(String name) {
    return 'Choose why you are reporting «$name»';
  }

  @override
  String get reasonWrongInfo => 'Listing info is wrong';

  @override
  String get reasonPrepayment => 'Asked for money before viewing';

  @override
  String get reasonFraud => 'Fraud or impersonation';

  @override
  String get reasonRude => 'Inappropriate behavior';

  @override
  String get reasonSpam => 'Duplicate or spam listing';

  @override
  String get reasonOther => 'Other reason';

  @override
  String get reportDetailsLabel => 'More details (optional)';

  @override
  String get reportDetailsHint => 'Tell us what happened…';

  @override
  String get reportPrivacyNote => 'Your report is confidential';

  @override
  String get reportSentTitle => 'Your report was received';

  @override
  String get reportSentBody =>
      'Thanks for helping keep Etmam safe. Our team will review it within 24 hours.';

  @override
  String get reportNumber => 'Report number';

  @override
  String get trackMyReports => 'Track it in «My reports»';

  @override
  String get callSellerTitle => 'Call the seller';

  @override
  String usuallyReplies(String time) {
    return 'Usually replies $time';
  }

  @override
  String get copyNumber => 'Copy number';

  @override
  String get callNow => 'Call now';

  @override
  String get noPrepaymentWarning =>
      'Never pay before viewing the project and papers';

  @override
  String get numberCopied => 'Number copied';

  @override
  String newMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You have $count new messages',
      one: 'You have 1 new message',
      zero: 'No new messages',
    );
    return '$_temp0';
  }

  @override
  String get chatSearchHint => 'Search by name or listing number…';

  @override
  String get onlineNow => 'Online now';

  @override
  String get chatsAll => 'All';

  @override
  String get chatsUnread => 'Unread';

  @override
  String get chatsArchived => 'Archived';

  @override
  String get typingNow => 'typing…';

  @override
  String youPrefix(String text) {
    return 'You: $text';
  }

  @override
  String get voiceMessage => 'Voice message';

  @override
  String get photoMessage => '📷 Photo';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get today => 'Today';

  @override
  String get noChats => 'No conversations yet';

  @override
  String get noChatsBody => 'Start a chat from any listing or seller profile';

  @override
  String get noUnreadChats => 'All caught up 👌';

  @override
  String get noArchivedChats => 'No archived conversations';

  @override
  String get noChatResults => 'No conversations match your search';

  @override
  String get startChatHint =>
      'Start a new chat from any listing or seller profile';

  @override
  String lastSeenToday(String time) {
    return 'Last seen today $time';
  }

  @override
  String lastSeenOn(String date) {
    return 'Last seen $date';
  }

  @override
  String get onlineStatus => 'Online';

  @override
  String get chatStartedAboutListing => 'New chat about a listing · Today';

  @override
  String get viewListingArrow => 'View listing ←';

  @override
  String get viewListingAction => 'View listing';

  @override
  String autoWelcomeAt(String time) {
    return 'Auto welcome message · $time';
  }

  @override
  String get messageHint => 'Write a message…';

  @override
  String chatEmptyTitle(String name) {
    return 'Start of your chat with $name';
  }

  @override
  String get chatEmptyBody =>
      'This is your first chat. Ask about any listing or set a viewing.';

  @override
  String chatTrust(String rating, String deals) {
    return 'Verified · $rating ★ · $deals deals';
  }

  @override
  String get chatSafety =>
      '🔒 Never pay before viewing and checking the papers';

  @override
  String get quickListingAvailable => 'Is it still available?';

  @override
  String get quickViewing => '📅 I want a viewing';

  @override
  String get quickMoreDetails => '💬 More details please?';

  @override
  String get quickLocation => '📍 Can you send the location?';

  @override
  String get quickYourListings => '📋 Your available listings?';

  @override
  String get quickSalam => 'Hello 👋';

  @override
  String get voiceComingSoon => 'Voice messages are coming soon';

  @override
  String get messageFailed => 'Not sent · tap to retry';

  @override
  String get menuViewProfile => 'View seller profile';

  @override
  String get menuSearch => 'Search in chat';

  @override
  String get menuMedia => 'Shared photos & links';

  @override
  String get menuMute => 'Mute notifications';

  @override
  String get menuPin => 'Pin chat';

  @override
  String get menuUnpin => 'Unpin chat';

  @override
  String get menuArchive => 'Archive chat';

  @override
  String get menuDelete => 'Delete chat';

  @override
  String get menuBlock => 'Block user';

  @override
  String get menuReport => 'Report user';

  @override
  String get cancel => 'Cancel';

  @override
  String searchResultOf(int index, int total) {
    return 'Result $index of $total';
  }

  @override
  String get noSearchResults => 'No results';

  @override
  String get mediaTitle => 'Photos & links';

  @override
  String withUser(String name) {
    return 'with $name';
  }

  @override
  String mediaPhotosTab(int count) {
    return 'Photos & videos ($count)';
  }

  @override
  String mediaLinksTab(int count) {
    return 'Links ($count)';
  }

  @override
  String get thisWeek => 'This week';

  @override
  String get earlier => 'Earlier';

  @override
  String get noMedia => 'No photos or links yet';

  @override
  String muteTitle(String name) {
    return 'Mute $name';
  }

  @override
  String get muteSubtitle => 'You will not get notifications during this time';

  @override
  String get muteHour => '1 hour';

  @override
  String get muteEightHours => '8 hours';

  @override
  String get muteWeek => '1 week';

  @override
  String get muteAlways => 'Always';

  @override
  String get muteAction => 'Mute';

  @override
  String get unmute => 'Unmute';

  @override
  String get deleteChatTitle => 'Delete chat?';

  @override
  String deleteChatBody(String name) {
    return 'All messages will be deleted for you only. $name keeps the chat.';
  }

  @override
  String blockUserTitle(String name) {
    return 'Block $name?';
  }

  @override
  String get blockUserBody =>
      'They will not be able to message or call you. You can unblock from settings.';

  @override
  String get chatPinned => 'Chat pinned';

  @override
  String get chatPinnedBody => 'It stays on top of your messages';

  @override
  String get chatUnpinned => 'Chat unpinned';

  @override
  String get chatArchived => 'Chat archived';

  @override
  String get chatArchivedBody => 'Find it in «Archived»';

  @override
  String get chatMuted => 'Chat muted';

  @override
  String get chatMutedBody => 'You will not get notifications';

  @override
  String get chatUnmuted => 'Chat unmuted';

  @override
  String get chatDeleted => 'Chat deleted';

  @override
  String userBlocked(String name) {
    return '$name blocked';
  }

  @override
  String get userBlockedBody => 'You can unblock from settings';

  @override
  String get callUser => 'Call';

  @override
  String get sendMessage => 'Send';

  @override
  String get attachPhoto => 'Attach photo';

  @override
  String get chatPhotoFailed => 'Could not open the photo';

  @override
  String get linkUnavailable => 'Could not open the link';

  @override
  String newNotificationsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You have $count new notifications',
      one: 'You have 1 new notification',
      zero: 'No new notifications',
    );
    return '$_temp0';
  }

  @override
  String get markAllRead => 'Mark all as read';

  @override
  String get notifTabAll => 'All';

  @override
  String get notifTabAuction => 'Auctions';

  @override
  String get notifTabMessages => 'Messages';

  @override
  String get notifTabFollowing => 'Following';

  @override
  String get notifTabAccount => 'Account';

  @override
  String get notifRaiseBid => 'Raise your bid';

  @override
  String get notifViewAuction => 'View auction';

  @override
  String get notifContactSeller => 'Contact seller';

  @override
  String get noNotifications => 'No notifications here';

  @override
  String get noNotificationsBody => 'New updates will show up here';

  @override
  String get allMarkedRead => 'All notifications marked as read';

  @override
  String get notificationSettings => 'Notification settings';

  @override
  String get timeNow => 'Now';

  @override
  String minutesShort(int count) {
    return '${count}m';
  }

  @override
  String hoursShort(int count) {
    return '${count}h';
  }

  @override
  String get followingTitle => 'Following';

  @override
  String followingSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Following $count sellers · get notified of new listings',
      one: 'Following 1 seller · get notified of new listings',
      zero: 'You are not following anyone yet',
    );
    return '$_temp0';
  }

  @override
  String get searchSellersHint => 'Search sellers…';

  @override
  String get sortHasNew => 'Has new';

  @override
  String get sortTopRated => 'Top rated';

  @override
  String get followedButton => 'Following';

  @override
  String sellerListingsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count listings',
      one: '1 listing',
    );
    return '$_temp0';
  }

  @override
  String newListingsBadge(int count) {
    return '$count new';
  }

  @override
  String unfollowTitle(String name) {
    return 'Unfollow $name?';
  }

  @override
  String get unfollowBody =>
      'You will stop getting his new listings. You can follow again from his profile anytime.';

  @override
  String get muteInsteadOfUnfollow => 'Instead: just mute notifications';

  @override
  String get keepFollowing => 'Keep following';

  @override
  String get unfollowedToastBody => 'You will not get his listing alerts';

  @override
  String get undoAction => 'Undo';

  @override
  String followNotificationsOff(String name) {
    return 'Muted $name';
  }

  @override
  String followNotificationsOn(String name) {
    return '$name unmuted';
  }

  @override
  String get noFollowingTitle => 'Not following anyone yet';

  @override
  String get noFollowingBody =>
      'Follow sellers you like from their profile and get notified of new projects.';

  @override
  String get browseProjects => 'Browse projects';

  @override
  String get noFollowingResults => 'No sellers match your search';

  @override
  String get dealsSubtitle => 'All your bids and listings in one place';

  @override
  String get dealsSubtitleEmpty => 'You have not added any listing yet';

  @override
  String get statMyAds => 'My listings';

  @override
  String get statReceived => 'Bids received';

  @override
  String get statMyBids => 'My bids';

  @override
  String get tabReceived => 'Bid requests';

  @override
  String phaseLive(int count) {
    return 'Live ($count)';
  }

  @override
  String phaseEnded(int count) {
    return 'Ended ($count)';
  }

  @override
  String get bidOutbid => 'Outbid';

  @override
  String get bidLeading => 'You lead';

  @override
  String get bidWon => 'You won 🎉';

  @override
  String get bidLost => 'Won by another bidder';

  @override
  String timeLeftClock(String time) {
    return '$time left';
  }

  @override
  String timeLeftDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String timeLeftHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours left',
      one: '1 hour left',
    );
    return '$_temp0';
  }

  @override
  String auctionEndedAt(String date) {
    return 'Ended · $date';
  }

  @override
  String endedOn(String date) {
    return 'Ended $date';
  }

  @override
  String get finalPrice => 'Final price';

  @override
  String get contactSellerToComplete => 'Contact the seller to close the deal';

  @override
  String get noLiveBids => 'No live bids';

  @override
  String get noEndedBids => 'No ended bids';

  @override
  String get noBidsBody =>
      'Bid on any project in Live Auctions and it shows here';

  @override
  String get newBidChip => 'New bid';

  @override
  String receivedBidsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bids',
      one: '1 bid',
    );
    return '$_temp0';
  }

  @override
  String get openingPriceLabel => 'Opening price';

  @override
  String viewBids(int count) {
    return 'View bids ($count)';
  }

  @override
  String get acceptedBidLabel => 'Accepted bid';

  @override
  String get buyerLabel => 'Buyer';

  @override
  String get bidsLabel => 'Bids';

  @override
  String get contactTopBidder => 'Contact the top bidder';

  @override
  String get endedNoSale => 'Ended without sale';

  @override
  String get noLiveAuctions => 'No live auctions on your listings';

  @override
  String get noEndedAuctions => 'No ended auctions';

  @override
  String get noAuctionsBody =>
      'When you list a project in auction, received bids show here';

  @override
  String get yourAdChip => 'Your listing';

  @override
  String get auctionLiveChip => 'Live';

  @override
  String receivedBidsTitle(int count) {
    return 'Bids received ($count)';
  }

  @override
  String get topBadge => 'Top';

  @override
  String get acceptNote =>
      'Accepting a bid ends the auction now and notifies the winner.';

  @override
  String acceptTopBid(String amount) {
    return 'Accept top bid · $amount';
  }

  @override
  String get endAuctionAction => 'End auction';

  @override
  String get extendAuctionAction => 'Extend auction';

  @override
  String acceptBidTitle(String name) {
    return 'Accept $name\'s bid?';
  }

  @override
  String acceptBidCaption(int count) {
    return 'Top bid out of $count';
  }

  @override
  String acceptBidBody(String name) {
    return 'The auction ends right away and $name gets notified.';
  }

  @override
  String get confirmAccept => 'Confirm';

  @override
  String get acceptedTitle => 'Congrats! Bid accepted 🎉';

  @override
  String acceptedBody(String name) {
    return 'We notified $name. Agree on the details and close the deal.';
  }

  @override
  String get buyerVerified => 'Buyer · Verified';

  @override
  String get projectLabel => 'Project';

  @override
  String get adNumberLabel => 'Listing number';

  @override
  String chatWithName(String name) {
    return 'Chat with $name';
  }

  @override
  String get backToRequests => 'Back to bid requests';

  @override
  String get extendTitle => 'Pick the new end time';

  @override
  String get currentEndLabel => 'Current:';

  @override
  String get dateLabel => 'Date';

  @override
  String get timeLabel => 'Time';

  @override
  String get amShort => 'AM';

  @override
  String get pmShort => 'PM';

  @override
  String extendSummary(String duration) {
    return 'The auction gets $duration longer';
  }

  @override
  String newEndAt(String date) {
    return 'New end: $date';
  }

  @override
  String get confirmNewEnd => 'Confirm new time';

  @override
  String get extendMustBeLater => 'Pick a time after the current end';

  @override
  String durationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String durationHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String durationMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String get auctionExtended => 'Auction extended';

  @override
  String auctionExtendedBody(String date) {
    return 'Ends $date';
  }

  @override
  String get endAuctionTitle => 'End the auction?';

  @override
  String endAuctionBody(int count) {
    return 'It closes without a sale and all $count bids are cancelled.';
  }

  @override
  String get auctionEndedToast => 'Auction ended';

  @override
  String auctionEndedToastBody(String title) {
    return 'All bidders on $title were notified';
  }

  @override
  String get myBidHistory => 'My bid history';

  @override
  String youAt(String time) {
    return 'You · $time';
  }

  @override
  String nameAt(String name, String time) {
    return '$name · $time';
  }

  @override
  String get viewFullProject => 'View full project details';

  @override
  String raiseBidMin(String amount) {
    return 'Raise your bid · min $amount';
  }

  @override
  String yesterdayAt(String time) {
    return 'Yesterday · $time';
  }

  @override
  String adsFilterAll(int count) {
    return 'All ($count)';
  }

  @override
  String adsFilterActive(int count) {
    return 'Active ($count)';
  }

  @override
  String adsFilterPaused(int count) {
    return 'Paused ($count)';
  }

  @override
  String adsFilterReview(int count) {
    return 'In review ($count)';
  }

  @override
  String adsFilterClosed(int count) {
    return 'Sold / Rented ($count)';
  }

  @override
  String get adStatusActive => 'Active';

  @override
  String get adStatusPaused => 'Paused';

  @override
  String get adStatusReview => 'In review';

  @override
  String get adStatusSold => 'Sold ✓';

  @override
  String get adStatusRented => 'Rented ✓';

  @override
  String get adTypeSale => 'Sale';

  @override
  String get adTypeRent => 'Rent';

  @override
  String adMeta(String category, String number) {
    return '$category · #$number';
  }

  @override
  String get priceLabel => 'Price';

  @override
  String get rentLabel => 'Rent';

  @override
  String get salePriceLabel => 'Sale price';

  @override
  String pricePerUnit(String price, String unit) {
    return '$price / $unit';
  }

  @override
  String get markSold => 'Mark as sold';

  @override
  String get markRented => 'Mark as rented';

  @override
  String get detailsAction => 'Details';

  @override
  String get pauseAd => 'Pause';

  @override
  String get reactivateAd => 'Reactivate listing';

  @override
  String get deleteAction => 'Delete';

  @override
  String get viewSaleDetails => 'View sale details';

  @override
  String get viewRentDetails => 'View rental details';

  @override
  String get pausedNote => 'Hidden from buyers until you reactivate it';

  @override
  String get reviewNote => 'Our team reviews it within 24 hours';

  @override
  String get noAdsTitle => 'No listings yet';

  @override
  String get noAdsBody =>
      'Have a project to sell, rent or auction? Add your first listing.';

  @override
  String get addFirstAd => 'Add your first listing';

  @override
  String get noAdsInFilter => 'No listings in this status';

  @override
  String get adMarkedSold => 'Marked as sold 🎉';

  @override
  String get adMarkedRented => 'Marked as rented 🎉';

  @override
  String get adClosedBody => 'Hidden from search, find it under Sold / Rented';

  @override
  String get adPausedToast => 'Listing paused';

  @override
  String get adReactivated => 'Your listing is visible again';

  @override
  String get adDeleted => 'Listing deleted';

  @override
  String get adRepublished => 'Sent for review';

  @override
  String get deleteAdTitle => 'Delete this listing?';

  @override
  String get deleteAdBody =>
      'The listing and its stats will be removed for good.';

  @override
  String get deleteAdAction => 'Delete listing';

  @override
  String get markSoldTitle => 'Mark as sold?';

  @override
  String get markRentedTitle => 'Mark as rented?';

  @override
  String get markClosedBody =>
      'It disappears from search; you can republish anytime.';

  @override
  String yourAdBanner(String type) {
    return 'Your listing · $type';
  }

  @override
  String adStatsLine(String views, String chats, String number) {
    return '👁 $views views · 💬 $chats chats · #$number';
  }

  @override
  String get toggleSoldTitle => 'Mark as sold';

  @override
  String get toggleSoldBody => 'It becomes «Sold» and leaves search';

  @override
  String get toggleRentedTitle => 'Mark as rented';

  @override
  String get toggleRentedBody => 'It becomes «Rented» and leaves search';

  @override
  String get editAd => 'Edit';

  @override
  String get republishAd => 'Republish';

  @override
  String get pausedBannerTitle => 'Your listing is paused ⏸';

  @override
  String get pausedBannerBody =>
      'Buyers cannot see or message you about it until you reactivate it.';

  @override
  String get visibleToggleTitle => 'Visible to buyers';

  @override
  String get visibleToggleBody => 'Turn on to show it in search again';

  @override
  String get reviewBannerTitle => 'Your listing is in review';

  @override
  String get reviewBannerBody =>
      'We review it within 24 hours and notify you once approved.';

  @override
  String get stepSubmitted => 'Submitted';

  @override
  String get stepReview => 'In review';

  @override
  String get stepPublished => 'Published';

  @override
  String get soldBannerTitle => 'Your listing was sold 🎉';

  @override
  String get rentedBannerTitle => 'Your listing was rented 🎉';

  @override
  String soldBannerBody(String date) {
    return 'Sold on $date; now hidden from search.';
  }

  @override
  String rentedBannerBody(String date) {
    return 'Rented on $date; now hidden from search.';
  }

  @override
  String get myAuctionBanner => 'Your listing · Live auction';

  @override
  String myAuctionStats(String views, String bids, String number) {
    return '👁 $views views · 🔨 $bids bids · #$number';
  }

  @override
  String get statFavorites => 'Favorites';

  @override
  String get statMyAdsShort => 'My listings';

  @override
  String get statMyBidsShort => 'My bids';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get becomeSellerTitle => 'Have a project to sell?';

  @override
  String get becomeSellerBody => 'List it and let thousands of buyers see it';

  @override
  String get addListingShort => 'Add listing';

  @override
  String get groupAccount => 'My account';

  @override
  String get groupActivity => 'My activity';

  @override
  String get groupPreferences => 'Preferences';

  @override
  String get groupSupport => 'Support';

  @override
  String get personalInfo => 'Personal info';

  @override
  String get securitySettings => 'Password & security';

  @override
  String get accountVerification => 'Account verification';

  @override
  String get notVerified => 'Not verified';

  @override
  String get verificationPending => 'In review';

  @override
  String get followingRow => 'Following';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get countryAndCurrency => 'Country & currency';

  @override
  String get appearanceSetting => 'Appearance';

  @override
  String get helpCenter => 'Help center';

  @override
  String get contactUs => 'Contact us';

  @override
  String get myReports => 'My reports';

  @override
  String get logoutAction => 'Log out';

  @override
  String get deleteAccountAction => 'Delete account';

  @override
  String appVersion(String version) {
    return 'Etmam · v$version';
  }

  @override
  String shareAppMessage(String link) {
    return 'Try Etmam: $link';
  }

  @override
  String get bioLabel => 'About you';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get changesSaved => 'Changes saved';

  @override
  String get changesSavedBody => 'Your personal info is up to date';

  @override
  String get noChanges => 'Nothing changed';

  @override
  String get cityHint => 'Your city';

  @override
  String get currentNumber => 'Current number';

  @override
  String get verifiedShort => 'Verified';

  @override
  String get newNumber => 'New number';

  @override
  String get newNumberHelper => 'We will send a code to the new number';

  @override
  String get sendVerificationCode => 'Send verification code';

  @override
  String get codeSentTitle => 'Code sent';

  @override
  String get codeSentBody => 'Enter the code we sent to the new number';

  @override
  String get confirmNewNumber => 'Confirm new number';

  @override
  String otpSentTo(String phone) {
    return 'We sent a 4-digit code to $phone';
  }

  @override
  String get phoneChanged => 'Phone number updated';

  @override
  String phoneChangedBody(String phone) {
    return 'Your new number is $phone';
  }

  @override
  String get changePasswordTitle => 'Change password';

  @override
  String get currentPasswordLabel => 'Current password';

  @override
  String get passwordRulesHelper =>
      'At least 8 characters with a capital letter and a number';

  @override
  String get passwordWeak =>
      'Use 8+ characters with a capital letter and a number';

  @override
  String get passwordMismatch => 'Passwords do not match';

  @override
  String get updatePassword => 'Update password';

  @override
  String get passwordUpdated => 'Password updated';

  @override
  String get passwordUpdatedBody => 'Use it next time you log in';

  @override
  String get protectionTitle => 'Protection';

  @override
  String get twoFactorTitle => 'Two-step verification';

  @override
  String get twoFactorBody => 'A code on every login';

  @override
  String get biometricTitle => 'Fingerprint / Face login';

  @override
  String get biometricBody => 'Open the app without a password';

  @override
  String get devicesTitle => 'Logged-in devices';

  @override
  String get thisDeviceActive => 'This device · Active now';

  @override
  String lastActive(String time) {
    return 'Last active $time';
  }

  @override
  String get signOutDevice => 'Sign out';

  @override
  String deviceSignedOut(String name) {
    return '$name was signed out';
  }

  @override
  String get verifyHeroTitle => 'Verify your account and earn trust';

  @override
  String get verifyHeroBody =>
      'Verified accounts get faster replies and auction priority';

  @override
  String verifyProgress(int done, int total) {
    return '$done of $total';
  }

  @override
  String get stepPhoneTitle => 'Phone number';

  @override
  String get stepDone => 'Verified';

  @override
  String get stepIdentityTitle => 'National ID / Residency';

  @override
  String get stepIdentityBody => 'Upload both sides of your ID';

  @override
  String get stepSelfieTitle => 'Selfie';

  @override
  String get stepSelfieBody => 'To confirm you own the ID';

  @override
  String get startAction => 'Start';

  @override
  String get nationalId => 'National ID';

  @override
  String get residency => 'Residency';

  @override
  String get idNumber => 'ID number';

  @override
  String get residencyNumber => 'Residency number';

  @override
  String get idNumberHint => '10 digits';

  @override
  String get idNumberInvalid => 'Must be 10 digits';

  @override
  String get idFront => 'Front side';

  @override
  String get idBack => 'Back side';

  @override
  String get uploaded => 'Uploaded ✓';

  @override
  String get retake => 'Retake';

  @override
  String get deleteAction2 => 'Delete';

  @override
  String captureSide(String side) {
    return 'Shoot the $side or upload';
  }

  @override
  String get imageRules => 'JPG or PNG · under 5MB';

  @override
  String get openCamera => 'Open camera';

  @override
  String get fromGallery => 'From gallery';

  @override
  String get idTipCorners => 'All corners are visible';

  @override
  String get idTipGlare => 'No glare or flash';

  @override
  String get idTipValid => 'The ID is valid';

  @override
  String get continueToSelfie => 'Continue to selfie';

  @override
  String get dataEncrypted => 'Your data is encrypted and never shown';

  @override
  String get uploadBothSides => 'Upload both sides first';

  @override
  String get selfieTitle => 'Fit your face in the frame';

  @override
  String get selfieBody => 'We compare it with your ID photo';

  @override
  String get faceDetected => 'Face detected';

  @override
  String get selfieTipStraight => 'Face straight';

  @override
  String get selfieTipLight => 'Good lighting';

  @override
  String get selfieTipGlasses => 'No sunglasses';

  @override
  String get takeSelfie => 'Take selfie';

  @override
  String get sendSelfie => 'Send for review';

  @override
  String get verificationSentTitle => 'Request received, in review';

  @override
  String get verificationSentBody =>
      'We review within 24 hours and notify you once verified.';

  @override
  String get stepIdentityShort => 'National ID';

  @override
  String get backToAccount => 'Done, back to my account';

  @override
  String get muteNotificationsTitle => 'Mute notifications';

  @override
  String get muteAllTitle => 'Mute all';

  @override
  String get muteAllBody => 'You will not get any notification';

  @override
  String get muteProjectsTitle => 'Mute project alerts';

  @override
  String get muteProjectsBody =>
      'New projects and price changes in your categories';

  @override
  String get muteFollowedTitle => 'Mute people you follow';

  @override
  String mutedCount(int muted, int total) {
    return 'Muted: $muted of $total';
  }

  @override
  String get appNotificationsTitle => 'App notifications';

  @override
  String get notifAuctionTitle => 'Auctions';

  @override
  String get notifAuctionBody => 'Outbid, ending soon, you won';

  @override
  String get notifMessagesTitle => 'Messages';

  @override
  String get notifMessagesBody => 'New message from a seller';

  @override
  String get notifFollowingTitle => 'Following';

  @override
  String get notifFollowingBody => 'A seller you follow listed a project';

  @override
  String get notifMyAdsTitle => 'My listings';

  @override
  String get notifMyAdsBody => 'Messages, approvals and expiry';

  @override
  String get notifPriceTitle => 'Price alerts';

  @override
  String get notifPriceBody => 'A favorite dropped in price';

  @override
  String get notifOffersTitle => 'Etmam news & offers';

  @override
  String get channelsTitle => 'Channels';

  @override
  String get channelSms => 'SMS';

  @override
  String get channelWhatsapp => 'WhatsApp';

  @override
  String get dndTitle => 'Do not disturb';

  @override
  String get dndBody => 'Silence 11 PM – 7 AM';

  @override
  String get muteFollowedHint =>
      'Pick whose alerts to mute. You still follow them.';

  @override
  String get mutedSellerBody => 'Notifications muted';

  @override
  String get activeSellerBody => 'Notified when they list';

  @override
  String get noFollowedMatch => 'No one matches';

  @override
  String get arabicName => 'Arabic';

  @override
  String get englishName => 'English';

  @override
  String get saveAction => 'Save';

  @override
  String get countryLabel => 'Country';

  @override
  String currencyOf(String name, String symbol) {
    return 'Currency: $name ($symbol)';
  }

  @override
  String get countryNote => 'Prices and projects follow your country';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get preferenceSaved => 'Saved';

  @override
  String get helpSearchHint => 'How can we help?';

  @override
  String get faqTitle => 'FAQ';

  @override
  String get faqAuction => 'Auctions';

  @override
  String get faqContact => 'Contact';

  @override
  String get faqSecurity => 'Security';

  @override
  String get faqAccount => 'Account';

  @override
  String get faqBuying => 'Buying';

  @override
  String get faqEmpty => 'No answer found, contact us';

  @override
  String get supportHeroTitle => 'Etmam team is here to help';

  @override
  String supportHours(int from, int to) {
    return 'Daily from $from AM to $to PM';
  }

  @override
  String get liveChat => 'Live chat';

  @override
  String avgReply(int minutes) {
    return 'Avg. reply: $minutes min';
  }

  @override
  String get emailUs => 'Email';

  @override
  String lastUpdated(String date) {
    return 'Last updated: $date';
  }

  @override
  String get couldNotOpen => 'Could not open the app';

  @override
  String get supportName => 'Etmam Support';

  @override
  String get quickVerification => 'Account verification';

  @override
  String get quickAuctionQuestion => 'Auction question';

  @override
  String get quickMyListing => 'Issue with my listing';

  @override
  String get quickPayment => 'Payment issue';

  @override
  String get quickReport => 'Report';

  @override
  String get logoutTitle => 'Log out?';

  @override
  String get logoutBody => 'You can log back in anytime.';

  @override
  String get deleteAccountTitle => 'Delete account permanently?';

  @override
  String get deleteAccountBody => 'All your data will be removed for good.';

  @override
  String get deleteReasonLabel => 'Why are you leaving? (optional)';

  @override
  String get deleteReasonHint => 'Pick a reason';

  @override
  String get deleteReasonNotUseful => 'Did not find what I need';

  @override
  String get deleteReasonDone => 'My deal is done';

  @override
  String get deleteReasonNotifications => 'Too many notifications';

  @override
  String get deleteReasonPrivacy => 'Privacy concerns';

  @override
  String get deleteReasonOther => 'Other';

  @override
  String get deleteAccountConfirm => 'Delete permanently';

  @override
  String get accountDeleted => 'Your account was deleted';

  @override
  String get reportsAll => 'All reports';

  @override
  String get reportStatusReview => 'In review';

  @override
  String get reportStatusResolved => 'Resolved';

  @override
  String get reportStatusRejected => 'Rejected';

  @override
  String get reportFilterAll => 'All';

  @override
  String reportAboutChat(String name) {
    return 'Chat report · $name';
  }

  @override
  String reportAboutListing(String name) {
    return 'Listing report · $name';
  }

  @override
  String reportAboutSeller(String name) {
    return 'Seller report · $name';
  }

  @override
  String reportReasonLine(String reason) {
    return 'Reason: $reason';
  }

  @override
  String reportListingLine(String number, String reason) {
    return 'Listing $number · Reason: $reason';
  }

  @override
  String get reportDetailsAction => 'Details';

  @override
  String get noReports => 'No reports';

  @override
  String get noReportsBody => 'Reports you send show up here';

  @override
  String get reportDetailsTitle => 'Report details';

  @override
  String listingLine(String number) {
    return 'Listing $number';
  }

  @override
  String get reportType => 'Report type';

  @override
  String get reportTypeChat => 'Chat report';

  @override
  String get reportTypeListing => 'Listing report';

  @override
  String get reportTypeSeller => 'Seller report';

  @override
  String get reasonLabel => 'Reason';

  @override
  String get sentAtLabel => 'Sent on';

  @override
  String get whatYouWrote => 'What you wrote';

  @override
  String attachmentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos',
      one: '1 photo',
    );
    return '$_temp0';
  }

  @override
  String get reportStagesTitle => 'Report progress';

  @override
  String get adminReplyTitle => 'Etmam team reply';

  @override
  String actionTaken(String action) {
    return 'Action: $action';
  }

  @override
  String get wasHelpful => 'Was this helpful?';

  @override
  String get helpfulYes => 'Yes 👍';

  @override
  String get helpfulNo => 'No 👎';

  @override
  String get thanksFeedback => 'Thanks for your feedback';

  @override
  String get askSupport => 'Questions? Contact support';

  @override
  String get greetingWelcome => 'Welcome 👋';

  @override
  String verifyStepOf(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String reportCodeLabel(String code) {
    return 'Report $code';
  }

  @override
  String get addAdTitle => 'Add your listing';

  @override
  String get addAdTypeQuestion => 'What kind of listing do you want to post?';

  @override
  String addAdStep(int step, int total) {
    return 'Step $step of $total';
  }

  @override
  String get addAdBack => 'Back';

  @override
  String get addAdTypeSale => 'Sale & takeover';

  @override
  String get addAdTypeSaleTag => 'Public project';

  @override
  String get addAdTypeSaleBody =>
      'Sell or hand over your whole project at a fixed or negotiable price';

  @override
  String get addAdTypePrivate => 'Private project';

  @override
  String get addAdTypePrivateTag => 'Confidential';

  @override
  String get addAdTypePrivateBody =>
      'Show your project to serious investors only, without revealing every detail';

  @override
  String get addAdTypeAuction => 'Auction';

  @override
  String get addAdTypeAuctionTag => 'Bidding';

  @override
  String get addAdTypeAuctionBody =>
      'Let buyers compete on your project until it reaches the highest price';

  @override
  String get addAdTypeRent => 'Rent';

  @override
  String get addAdTypeRentTag => 'Daily · Monthly · Yearly';

  @override
  String get addAdTypeRentBody =>
      'Rent out a shop, apartment, chalet or land with your own periods and prices';

  @override
  String get addAdChipRestaurants => 'Restaurants';

  @override
  String get addAdChipShops => 'Shops';

  @override
  String get addAdChipCompanies => 'Companies';

  @override
  String get addAdChipChat => 'Chat contact';

  @override
  String get addAdChipWhatsapp => 'WhatsApp';

  @override
  String get addAdChipOpeningPrice => 'Opening price';

  @override
  String get addAdChipDuration => 'Auction length';

  @override
  String get addAdChipApartments => 'Apartments';

  @override
  String get addAdChipChalets => 'Chalets';

  @override
  String get addAdReviewNote =>
      'Every listing is reviewed by our team and goes live within 24 hours';

  @override
  String get addAdContinue => 'Continue';

  @override
  String addAdContinueWith(String name) {
    return 'Continue · $name';
  }

  @override
  String get addAdChooseCategory => 'Choose a category';

  @override
  String get addAdCategorySubtitleSale =>
      'Sale & takeover · each category has its own details';

  @override
  String get addAdCategorySubtitleAuction =>
      'Auction · each category has its own details';

  @override
  String get addAdCategorySubtitlePrivate =>
      'Private project · short, confidential details';

  @override
  String get addAdSearchCategory => 'Search categories…';

  @override
  String get addAdNoCategory => 'No category matches';

  @override
  String addAdCategoryName(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'restaurant': 'Restaurant',
      'cafe': 'Café',
      'women_salon': 'Women\'s salon',
      'men_salon': 'Men\'s salon',
      'company': 'Company',
      'factory': 'Factory',
      'shop': 'Shop',
      'jewelry': 'Jewelry',
      'chalet': 'Chalet',
      'project': 'Project',
      'bakery': 'Bakery',
      'kitchen': 'Kitchen',
      'central_kitchen': 'Central kitchen',
      'platform': 'Online platform',
      'gym': 'Gym',
      'flowers': 'Flowers',
      'perfumes': 'Perfumes & incense',
      'office': 'Office',
      'clinic': 'Medical clinic',
      'license': 'Commercial license',
      'juice': 'Juices',
      'vacant_shop': 'Vacant shop',
      'clothes': 'Clothes',
      'grocery': 'Grocery',
      'sweets': 'Sweets',
      'car_wash': 'Car wash',
      'contracting': 'Contracting',
      'carpentry': 'Carpentry',
      'health_institute': 'Health institute',
      'produce': 'Fruits & vegetables',
      'refreshments': 'Refreshments',
      'cars': 'Cars',
      'electronics': 'Electronics',
      'animals': 'Animals',
      'distinctive_plates': 'Distinctive plate',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String addAdRentType(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'apartment': 'Apartment',
      'villa': 'Villa',
      'land': 'Land',
      'chalet': 'Chalet',
      'room': 'Room',
      'other': 'Shop',
    });
    return '$_temp0';
  }

  @override
  String get addAdRentTypeTitle => 'Property type';

  @override
  String get addAdRentNote =>
      'You set the rental periods (daily · monthly · yearly) and the price of each';

  @override
  String addAdSaleHeader(String name) {
    return 'Listing details · $name';
  }

  @override
  String addAdAuctionHeader(String name) {
    return 'Auction details · $name';
  }

  @override
  String addAdPrivateHeader(String name) {
    return 'Private project · $name';
  }

  @override
  String addAdRentHeader(String name) {
    return 'Rental details · $name';
  }

  @override
  String get addAdProjectPhotos => 'Project photos';

  @override
  String get addAdPropertyPhotos => 'Property photos';

  @override
  String addAdPhotosLimit(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Up to $count photos',
      one: 'Up to 1 photo',
    );
    return '$_temp0';
  }

  @override
  String get addAdAddPhotos => 'Add photos';

  @override
  String get addAdPhotosFooter =>
      'The first photo is the cover · long-press and drag to reorder';

  @override
  String get addAdCover => 'Cover';

  @override
  String get addAdRemove => 'Remove';

  @override
  String get addAdChange => 'Change';

  @override
  String get addAdBasicInfo => 'Basic information';

  @override
  String get addAdAdTitle => 'Listing title';

  @override
  String get addAdShortDescription => 'Short description';

  @override
  String addAdExample(String text) {
    return 'e.g. $text';
  }

  @override
  String get addAdCountry => 'Country';

  @override
  String get addAdCity => 'City';

  @override
  String get addAdChoose => 'Choose';

  @override
  String get addAdAddress => 'District & street';

  @override
  String get addAdDistrict => 'District';

  @override
  String get addAdRequired => 'This field is required';

  @override
  String addAdCounter(int count, int max) {
    return '$count / $max';
  }

  @override
  String get addAdPrice => 'Price';

  @override
  String get addAdAskingPrice => 'Asking price';

  @override
  String get addAdNegotiable => 'Price is negotiable';

  @override
  String get addAdShareTitle => 'Share offered';

  @override
  String get addAdShareFull => '100% · Full sale';

  @override
  String get addAdSharePartial => 'Partial share';

  @override
  String get addAdShareQuestion => 'What percentage do you want to sell?';

  @override
  String addAdShareNote(int percent, int remaining) {
    return 'The buyer gets $percent% of the project and you stay a partner with $remaining%';
  }

  @override
  String get addAdCategoryData => 'Category details';

  @override
  String get addAdTypeData => 'Type details';

  @override
  String get addAdProjectStatus => 'Project status';

  @override
  String get addAdProjectStage => 'Project stage';

  @override
  String get addAdOwnership => 'Ownership & lease';

  @override
  String get addAdOwnershipQuestion => 'Is the place owned or leased?';

  @override
  String get addAdOwned => 'Owned';

  @override
  String get addAdLeased => 'Leased';

  @override
  String get addAdLeaseExpired => 'Lease expired';

  @override
  String get addAdDeedAvailable => 'Title deed available in the seller\'s name';

  @override
  String get addAdOwnedNote =>
      'Owned · no yearly rent for the buyer, and ownership transfers with the deal';

  @override
  String get addAdAnnualRent => 'Yearly rent';

  @override
  String get addAdLeaseRemaining => 'Remaining lease term';

  @override
  String get addAdLeaseRemainingHint => '6 years';

  @override
  String get addAdLeaseEnd => 'Yearly lease end date';

  @override
  String get addAdLastAnnualRent => 'Yearly rent (last contract)';

  @override
  String get addAdContractEnd => 'Contract end date';

  @override
  String get addAdExpiredNote =>
      'Contract expired · the buyer renews with the owner at the same rent or as agreed';

  @override
  String get addAdPickDate => 'Pick a date';

  @override
  String get addAdFullDescriptionTitle => 'Full description';

  @override
  String get addAdFullDescriptionProject =>
      'Write a full description of the project';

  @override
  String get addAdFullDescription => 'Write a full description';

  @override
  String get addAdDescriptionHintSale =>
      'Tell buyers about the location, customers, finishing, staff and anything they care about…';

  @override
  String get addAdDescriptionHintAuction =>
      'Tell bidders about the location, customers, finishing, staff and anything they care about…';

  @override
  String get addAdDescriptionHintRent =>
      'Tell renters about the property, the district, the finishing and nearby services…';

  @override
  String get addAdIncludes => 'The sale includes';

  @override
  String get addAdIncludesHint => 'Pick everything included in the deal';

  @override
  String get addAdAddItem => 'Add item';

  @override
  String get addAdAmenities => 'Amenities & features';

  @override
  String get addAdAmenitiesHint => 'Pick everything available';

  @override
  String get addAdAddFeature => 'Add feature';

  @override
  String get addAdOptionHint => 'Type the item name';

  @override
  String get addAdAddAction => 'Add';

  @override
  String get addAdSaleReason => 'Reason for selling';

  @override
  String get addAdSaleReasonQuestion => 'Why are you selling?';

  @override
  String get addAdLicenses => 'Licenses';

  @override
  String get addAdLicensesHint => 'Turn on valid ones and set their expiry';

  @override
  String addAdLicense(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'commercial_register': 'Commercial register',
      'municipality': 'Municipality license',
      'civil_defense': 'Civil defense permit',
      'other': 'Health certificate',
    });
    return '$_temp0';
  }

  @override
  String get addAdPickExpiry => 'Pick expiry date ▾';

  @override
  String addAdExpiresOn(String date) {
    return 'Valid until $date ▾';
  }

  @override
  String get addAdNotValid => 'Not valid';

  @override
  String get addAdLicenseExpiry => 'License expiry date';

  @override
  String addAdQuickPick(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'sixMonths': 'In 6 months',
      'year': 'In a year',
      'twoYears': 'In 2 years',
      'other': 'In 3 years',
    });
    return '$_temp0';
  }

  @override
  String addAdValidForMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Valid for $count months from today',
      one: 'Valid for 1 month from today',
      zero: 'The license expires this month',
    );
    return '$_temp0';
  }

  @override
  String addAdValidForYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Valid for $count years from today',
      one: 'Valid for 1 year from today',
    );
    return '$_temp0';
  }

  @override
  String get addAdConfirmDate => 'Confirm date';

  @override
  String get addAdDocuments => 'Documents';

  @override
  String get addAdDocumentsHintSale => 'Optional · builds buyer trust';

  @override
  String get addAdDocumentsHintAuction => 'Optional · builds bidder trust';

  @override
  String get addAdDocumentsTitle =>
      'Upload the register, licenses, lease contract';

  @override
  String get addAdDocumentsSubtitle => 'PDF or images · up to 10MB each';

  @override
  String get addAdFileTooLarge => 'The file is larger than 10MB';

  @override
  String get addAdMapTitle => 'Location on the map';

  @override
  String get addAdMapCaptionProject =>
      'Move the map to pin the exact project location';

  @override
  String get addAdMapCaptionProperty =>
      'Move the map to pin the exact property location';

  @override
  String get addAdAuctionSettings => 'Auction settings';

  @override
  String get addAdAuctionSettingsHint => 'Set once';

  @override
  String get addAdOpeningPrice => 'Opening price';

  @override
  String get addAdOpeningPriceHelper => 'The first bid starts at this price';

  @override
  String get addAdMinIncrement => 'Minimum increment';

  @override
  String get addAdReservePrice => 'Reserve price';

  @override
  String get addAdReservePriceHint => 'Optional · hidden';

  @override
  String get addAdAuctionDuration => 'Auction length';

  @override
  String get addAdDuration24h => '24 hours';

  @override
  String addAdDurationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get addAdStartsAt => 'Starts';

  @override
  String get addAdEndsAt => 'Ends';

  @override
  String get addAdToday => 'Today';

  @override
  String get addAdAntiSnipe =>
      'Any bid in the last 5 minutes extends the auction by 5 minutes so everyone gets a chance';

  @override
  String get addAdAuctionEndTitle => 'When does the auction end?';

  @override
  String get addAdAuctionStartTitle => 'When does the auction start?';

  @override
  String get addAdHour => 'Hour';

  @override
  String get addAdMinute => 'Minute';

  @override
  String addAdAuctionLength(String duration) {
    return 'Auction length: $duration';
  }

  @override
  String addAdAuctionWindow(String start, String end) {
    return 'Starts $start · ends $end';
  }

  @override
  String get addAdAuctionStartPast => 'The start must be now or later';

  @override
  String get addAdAuctionEndBeforeStart => 'The end must be after the start';

  @override
  String get addAdConfirmTime => 'Confirm time';

  @override
  String get addAdPrivateBannerTitle => 'Confidential listing';

  @override
  String get addAdPrivateBannerBody =>
      'We only show the name, category, price and city; you share the rest in chat with interested buyers';

  @override
  String get addAdProjectData => 'Project details';

  @override
  String get addAdProjectName => 'Project name';

  @override
  String get addAdCategory => 'Category';

  @override
  String get addAdLocation => 'Location';

  @override
  String get addAdLocationCityOnly => 'City only · no exact address';

  @override
  String get addAdContact => 'Contact method';

  @override
  String get addAdContactHint => 'Pick at least one';

  @override
  String get addAdContactChat => 'In-app chat';

  @override
  String get addAdContactChatHint => 'You get notified with every message';

  @override
  String get addAdContactWhatsapp => 'WhatsApp';

  @override
  String get addAdWhatsappNumber => 'WhatsApp number';

  @override
  String get addAdInvalidPhone => 'The number is incomplete';

  @override
  String get addAdContactRequired => 'Pick at least one contact method';

  @override
  String get addAdCoverTitle => 'Cover photo';

  @override
  String get addAdCoverHint => 'Optional · shown blurred';

  @override
  String get addAdCoverUpload => 'Upload one photo of the project';

  @override
  String get addAdCoverUploadHint => 'Only people you approve see it clearly';

  @override
  String get addAdAvailability => 'When is it available?';

  @override
  String addAdAvailableNow(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {'other': 'Available now'});
    return '$_temp0';
  }

  @override
  String get addAdAvailableFrom => 'From a set date';

  @override
  String get addAdAvailableDate => 'Available from';

  @override
  String get addAdRentPeriods => 'Rental periods & prices';

  @override
  String get addAdRentPeriodsHint => 'Turn on the periods that suit you';

  @override
  String addAdRentPeriod(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'daily': 'Daily rent',
      'weekly': 'Weekly rent',
      'monthly': 'Monthly rent',
      'other': 'Yearly rent',
    });
    return '$_temp0';
  }

  @override
  String addAdPeriodUnit(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'daily': 'night',
      'weekly': 'week',
      'monthly': 'month',
      'other': 'year',
    });
    return '$_temp0';
  }

  @override
  String addAdPeriodPrice(String unit) {
    return 'Price per $unit';
  }

  @override
  String get addAdPeriodRequired => 'Turn on at least one rental period';

  @override
  String get addAdRentTerms => 'Rental terms';

  @override
  String get addAdContinueToReview => 'Continue to review';

  @override
  String get addAdSaveDraft => 'Save as draft';

  @override
  String get addAdMissingFields => 'Some required fields are still empty';

  @override
  String get addAdSubmitFailed => 'Something went wrong, try again';

  @override
  String get addAdSubmittedTitle => 'Your listing is under review';

  @override
  String addAdSubmittedBody(int number) {
    return 'Listing #$number · every listing is reviewed and goes live within 24 hours';
  }

  @override
  String get addAdGoToMyAds => 'My listings';

  @override
  String get addAdDraftSaved => 'Saved as a draft';

  @override
  String get addAdDraftSavedHint =>
      'Find it in My listings and finish it any time';

  @override
  String get addAdLoadFailed => 'Couldn\'t load the category details';

  @override
  String get tradeTitle => 'Agencies & distribution';

  @override
  String get tradeSubtitle =>
      'Exclusive agencies, distributors and wholesale products';

  @override
  String get tradeTabAgencies => 'Agencies';

  @override
  String get tradeTabDistributors => 'Distributors';

  @override
  String get tradeTabProducts => 'Products';

  @override
  String get tradeSearchAgencies => 'Search by agency or brand…';

  @override
  String get tradeSearchDistributors => 'Search by distributor or area…';

  @override
  String get tradeSearchProducts => 'Search wholesale products…';

  @override
  String tradeAgenciesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'agencies available',
      one: 'agency available',
    );
    return '$_temp0';
  }

  @override
  String tradeDistributorsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'distributors available',
      one: 'distributor available',
    );
    return '$_temp0';
  }

  @override
  String tradeProductsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'products available',
      one: 'product available',
    );
    return '$_temp0';
  }

  @override
  String get tradeEmptyTitle => 'No results found';

  @override
  String get tradeEmptyBody => 'Try another word or clear the filter';

  @override
  String get tradeDetails => 'Details';

  @override
  String get tradeContactAgent => 'Contact the agent';

  @override
  String get tradeContactDistributor => 'Contact the distributor';

  @override
  String get tradeRequestQuote => 'Request a quote';

  @override
  String get tradeChatContact => 'Chat now';

  @override
  String get tradeVerified => 'Verified';

  @override
  String get tradeNew => 'New';

  @override
  String get tradeWholesale => 'Wholesale';

  @override
  String get agencyExclusive => 'Exclusive';

  @override
  String get agencyNonExclusive => 'Non-exclusive';

  @override
  String get tradeCoverageArea => 'Coverage area';

  @override
  String get tradeAgencyType => 'Agency type';

  @override
  String get tradeCoverage => 'Coverage';

  @override
  String get tradeFleet => 'Fleet';

  @override
  String get tradeSalesPoints => 'Points of sale';

  @override
  String tradeFleetShort(int count) {
    return '$count vehicles';
  }

  @override
  String tradeMinOrderShort(String amount) {
    return 'Min. order: $amount';
  }

  @override
  String get tradeMinOrder => 'Min. order';

  @override
  String get tradeWholesalePrice => 'Wholesale price';

  @override
  String get tradeShortDescription => 'Short description';

  @override
  String get tradeFromAdvertiser => 'From the advertiser';

  @override
  String get tradeAgencyInfo => 'Agency details';

  @override
  String get tradeAgencyName => 'Agency name';

  @override
  String get tradeCompanyOwner => 'Company / owner';

  @override
  String get tradeAgencyCategory => 'Agency category';

  @override
  String get tradeAgencyCategoryHint =>
      'Choose the agency category you\'re looking for';

  @override
  String get tradeLocation => 'Location';

  @override
  String get tradeRequiredCoverage => 'Required coverage area';

  @override
  String get tradeRequiredCapital => 'Required capital';

  @override
  String tradeFrom(String amount) {
    return 'From $amount';
  }

  @override
  String get tradeDistributorInfo => 'Distributor details';

  @override
  String get tradeDistributorName => 'Distributor name';

  @override
  String get tradeDistributionType => 'Distribution type';

  @override
  String get tradeDistributionCategory => 'Distribution category';

  @override
  String get tradeDistributionCategoryHint =>
      'Choose the distribution category you\'re looking for';

  @override
  String get tradeCoverageAreas => 'Coverage areas';

  @override
  String get tradeFleetLong => 'Distribution fleet';

  @override
  String tradeFleetValue(int count) {
    return '$count delivery vehicles';
  }

  @override
  String tradeSalesPointsValue(int count) {
    return '$count+ points of sale';
  }

  @override
  String get tradeFoundedYear => 'Founded';

  @override
  String tradeDistributorSince(String kind, String year) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'approved': 'Approved distributor · since $year',
      'other': 'Distributor · since $year',
    });
    return '$_temp0';
  }

  @override
  String get tradeProductInfo => 'Product details';

  @override
  String get tradeProductName => 'Product name';

  @override
  String get tradeSupplier => 'Supplier / factory';

  @override
  String get tradeProductsCategory => 'Products category';

  @override
  String get tradeProductsCategoryHint =>
      'Choose the products category you\'re looking for';

  @override
  String get tradePackContent => 'Carton contents';

  @override
  String get tradeMinOrderQuantity => 'Minimum order quantity';

  @override
  String get tradeDelivery => 'Delivery';

  @override
  String get tradePreparation => 'Preparation time';

  @override
  String get tradeFilterAgencies => 'Filter agencies';

  @override
  String get tradeFilterAgenciesHint =>
      'Choose the country, city and agency category';

  @override
  String get tradeFilterDistributors => 'Filter distributors';

  @override
  String get tradeFilterDistributorsHint =>
      'Choose the country, city and distribution category';

  @override
  String get tradeFilterProducts => 'Filter products';

  @override
  String get tradeFilterProductsHint =>
      'Choose the country, city and products category';

  @override
  String get tradeShowAgencies => 'Show agencies';

  @override
  String get tradeShowDistributors => 'Show distributors';

  @override
  String get tradeShowProducts => 'Show products';

  @override
  String get tradeAllCountries => 'All countries';

  @override
  String get tradeAll => 'All';

  @override
  String get tradeConfirmCategory => 'Confirm category';

  @override
  String tradeWhatsAppMessage(String title) {
    return 'Hi, I saw your listing \"$title\" on Etmam and I\'d like to ask about it';
  }

  @override
  String tradeCategory(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'restaurants_cafes': 'Restaurants & cafés',
      'food_beverages': 'Food & beverages',
      'cosmetics_care': 'Cosmetics & personal care',
      'cleaning_paper': 'Cleaning & paper products',
      'baby_products': 'Baby products',
      'medical_pharma': 'Medical & pharmacy supplies',
      'building_decor': 'Building & décor materials',
      'clothing_fashion': 'Clothing & fashion',
      'electronics': 'Electronics & devices',
      'plastic_packaging': 'Plastics & packaging',
      'furniture': 'Furniture & furnishings',
      'cars_parts': 'Cars & spare parts',
      'sweets_biscuits': 'Sweets & biscuits',
      'chips_snacks': 'Chips & snacks',
      'dairy_chilled': 'Dairy & chilled',
      'beverages_water': 'Beverages & water',
      'staple_foods': 'Staple foods (groceries)',
      'frozen_meat': 'Frozen food & meat',
      'bakery_ready': 'Ready bakery & pastries',
      'perfumes_cosmetics': 'Perfumes & cosmetics',
      'diapers_care': 'Diapers & care products',
      'shop_packaging': 'Shop packaging supplies',
      'coffee_tea_dates': 'Coffee, tea & dates',
      'medical_supplies': 'Medical supplies',
      'grocery_supplies': 'Grocery & supermarket supplies',
      'car_parts_oils': 'Car parts & oils',
      'phone_accessories': 'Phone accessories',
      'light_building_tools': 'Building materials & light tools',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String distributionType(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'exclusive': 'Exclusive distributor',
      'non_exclusive': 'Non-exclusive distributor',
      'wholesale': 'Wholesale distributor',
      'retail': 'Retail / direct coverage',
      'other': 'Distributor',
    });
    return '$_temp0';
  }

  @override
  String get industryTitle => 'Saudi industries & products';

  @override
  String get industrySubtitle => 'Saudi factories supplying Kuwait';

  @override
  String get industrySearchHint => 'Search Saudi factories or products…';

  @override
  String get industryChannelTitle => 'From Saudi factories to Kuwaiti traders';

  @override
  String get industryChannelBody => 'Contact the factory directly';

  @override
  String industryFactoriesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Saudi factories',
      one: 'Saudi factory',
    );
    return '$_temp0';
  }

  @override
  String get industryEmptyTitle => 'No factories found';

  @override
  String get industryMadeInSaudi => 'Made in Saudi';

  @override
  String get industrySuppliesKuwait => 'Supplies Kuwait';

  @override
  String industryFactoryLocation(String city) {
    return 'Factory · $city';
  }

  @override
  String industryVerifiedFactory(String location) {
    return 'Verified factory · $location';
  }

  @override
  String get industryAbout => 'About the factory';

  @override
  String get industryInfo => 'Factory details';

  @override
  String get industryFactoryName => 'Factory name';

  @override
  String get industryTypeHint => 'Choose the industry you\'re looking for';

  @override
  String get industryAll => 'All industries';

  @override
  String get industryConfirm => 'Confirm industry';

  @override
  String get industryPlace => 'Location';

  @override
  String get industrySells => 'Products';

  @override
  String get industryLeadTime => 'Delivery time to Kuwait';

  @override
  String get industryFilterTitle => 'Filter factories';

  @override
  String get industryFilterHint => 'Choose the factory city and industry';

  @override
  String get industryOrigin => 'Country of origin';

  @override
  String get industryOriginValue => 'Saudi Arabia · Saudi made';

  @override
  String get industryFactoryCity => 'Factory city';

  @override
  String get industryShowFactories => 'Show factories';

  @override
  String industryName(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'water_beverages': 'Water & beverages',
      'food': 'Food industries',
      'dates': 'Dates & date products',
      'dairy': 'Dairy products',
      'plastic_packaging': 'Plastics & packaging',
      'paper_cleaning': 'Paper & cleaning products',
      'chemicals': 'Chemical industries',
      'building_materials': 'Building materials',
      'perfumes_cosmetics': 'Perfumes & cosmetics',
      'pharma': 'Pharmaceuticals & medical supplies',
      'metals': 'Metals & steel',
      'furniture_wood': 'Furniture & wood',
      'electronics': 'Appliances & electronics',
      'textiles': 'Clothing & textiles',
      'agriculture': 'Agriculture & feed',
      'car_parts': 'Car parts',
      'other': 'Other',
    });
    return '$_temp0';
  }

  @override
  String homeBusinessBadge(String kind, String name) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'agency': 'Agency account',
      'distributor': 'Distributor account',
      'products': 'Products account',
      'factory': 'Factory account',
      'other': 'Business account',
    });
    return '$_temp0 · $name';
  }

  @override
  String addAdBusinessTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'agency': 'Agency',
      'distributor': 'Distributor',
      'products': 'Add product',
      'factory': 'Add your factory',
      'other': 'Business ad',
    });
    return '$_temp0';
  }

  @override
  String addAdBusinessTag(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'agency': 'Agency offer',
      'distributor': 'Distributor offer',
      'products': 'Product offer',
      'factory': 'Factory offer',
      'other': 'Business offer',
    });
    return '$_temp0';
  }

  @override
  String addAdBusinessBody(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'agency': 'Show your agency and let interested traders reach you',
      'distributor': 'Show your distribution services and let agencies and factories reach you',
      'products': 'Show your wholesale products and let traders and distributors reach you',
      'factory': 'Show your factory and products to traders in Kuwait',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String businessAdTitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'agency': 'Add agency',
      'distributor': 'Add distributor',
      'products': 'Add product',
      'factory': 'Add factory',
      'other': 'Add ad',
    });
    return '$_temp0';
  }

  @override
  String businessAdSubtitle(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'agency': 'Show your agency to interested traders',
      'distributor': 'Offer distribution services to factories and agencies',
      'products': 'Show your wholesale products to traders and distributors',
      'factory': 'Show your factory to traders in Kuwait',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get businessAdAgencyPhoto => 'Agency photo';

  @override
  String get businessAdAgencyPhotoHint => 'Shown on the agency card';

  @override
  String get businessAdUploadAgency => 'Upload agency photos';

  @override
  String get businessAdUploadHint => 'Up to 6 photos · JPG or PNG';

  @override
  String get businessAdAgencyInfo => 'Agency information';

  @override
  String get businessAdAgencyNameHint => 'e.g. Baby diapers & wipes agency';

  @override
  String get businessAdCompanyName => 'Company or establishment name';

  @override
  String get businessAdFromAccount => 'From your account details';

  @override
  String get businessAdAgencyDescriptionHint =>
      'e.g. Baby diapers and wipes in all sizes, looking for an agent with a warehouse and sales points.';

  @override
  String get businessAdCoverageHint => 'e.g. Riyadh region';

  @override
  String get businessAdDistributorInfo => 'Distributor information';

  @override
  String get businessAdDistributorNameHint => 'e.g. Al Sahel Distribution Co.';

  @override
  String get businessAdDescription => 'Description';

  @override
  String get businessAdDistributorDescriptionHint =>
      'e.g. We distribute food and cleaning products to groceries and supermarkets in Riyadh and Qassim.';

  @override
  String get businessAdPhoto => 'Photo';

  @override
  String get businessAdFleetPhotoHint => 'Fleet or warehouse photo';

  @override
  String get businessAdUploadDistributor => 'Upload distributor photos';

  @override
  String get businessAdDistributionData => 'Distribution details';

  @override
  String get businessAdSector => 'Sector';

  @override
  String get businessAdLocationCoverage => 'Location & coverage';

  @override
  String get businessAdRegionsHelper => 'You can pick more than one region';

  @override
  String get businessAdFleetCount => 'Distribution fleet size';

  @override
  String get businessAdSalesPointsCount => 'Number of sales points';

  @override
  String get businessAdCarUnit => 'vehicles';

  @override
  String get businessAdPointUnit => 'points';

  @override
  String get businessAdTypeRequired => 'Choose the distribution type';

  @override
  String get businessAdFactoryNameHint => 'e.g. Nabaa Al Janoub water factory';

  @override
  String get businessAdSellsHint =>
      'e.g. Bottled water, alkaline water, water gallons';

  @override
  String get businessAdFactoryPhoto => 'Factory photo';

  @override
  String get businessAdFactoryPhotoHint => 'Shown on the factory card';

  @override
  String get businessAdUploadFactory => 'Upload factory & product photos';

  @override
  String get businessAdSupplyKuwait => 'Supplying Kuwait';

  @override
  String get businessAdFactoryDescriptionHint =>
      'e.g. A bottled water factory in Abha producing drinking water, alkaline water and gallons in all sizes.';

  @override
  String dealsBusinessTab(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'agency': 'Agency ads',
      'distributor': 'Distributor ads',
      'products': 'Distributor ads',
      'factory': 'Factory ads',
      'other': 'Business ads',
    });
    return '$_temp0';
  }

  @override
  String businessAdsFilter(String status, int count) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'active': 'Active',
      'other': 'Paused',
    });
    return '$_temp0 ($count)';
  }

  @override
  String businessAdDistributionShort(String key) {
    String _temp0 = intl.Intl.selectLogic(key, {
      'exclusive': 'Exclusive distributor',
      'non_exclusive': 'Non-exclusive distributor',
      'wholesale': 'Wholesale distributor',
      'retail': 'Retail distributor',
      'other': 'Distributor',
    });
    return '$_temp0';
  }

  @override
  String get businessAdStatViews => 'Views';

  @override
  String get businessAdStatChats => 'Chats';

  @override
  String get businessAdStatSaves => 'Saves';

  @override
  String get businessAdDetails => 'Ad details';

  @override
  String get businessAdLiveTitle => 'Ad is live';

  @override
  String get businessAdPausedTitle => 'Ad is paused';

  @override
  String businessAdVisibleBody(String kind, String posted) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'agency': 'Visible to traders in Agencies',
      'distributor': 'Visible to factories and agencies in Distributors',
      'products': 'Visible to factories and agencies in Distributors',
      'factory': 'Visible to Kuwait traders in Saudi Industries',
      'other': 'Visible to traders',
    });
    return '$_temp0 · $posted';
  }

  @override
  String businessAdPostedDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Posted $count days ago',
      one: 'Posted 1 day ago',
      zero: 'Posted today',
    );
    return '$_temp0';
  }

  @override
  String get businessAdEdit => 'Edit ad';

  @override
  String get businessAdPause => 'Pause';

  @override
  String get businessAdActivate => 'Activate';

  @override
  String get welcomeAgencies => 'Agents, distributors & products';

  @override
  String get welcomeSaudiIndustries => 'Saudi industries';

  @override
  String homeAccountBadge(String type) {
    return '$type account';
  }

  @override
  String get homeGuestBadge => 'Browsing as a guest';

  @override
  String get searchFilterTitle => 'Search & filter';

  @override
  String get searchFilterSubtitle =>
      'Type what you\'re looking for and pick your filters';

  @override
  String get allListingsSubtitle =>
      'Every listing from every section in one place';

  @override
  String get registerPhoneSubtitle =>
      'Just your phone number. We\'ll text you a code to activate your account';

  @override
  String get registerSuccessPhoneBody =>
      'Welcome! Browse all opportunities now. We\'ll ask for the rest of your details when you verify your account.';

  @override
  String get otpStepPhone => '1 · Phone';

  @override
  String get businessProfileSent =>
      'Your business details were saved and sent for review';

  @override
  String get stepProfileTitle => 'Account details';

  @override
  String get stepProfileBody => 'Your name, photo, city and a short bio';

  @override
  String get stepBusinessProfileBody =>
      'Representative, company and commercial registration details';

  @override
  String get saveAndContinue => 'Save and continue';

  @override
  String get profileDetailsSavedBody =>
      'Account details are done. Continue with the remaining verification steps';

  @override
  String get profileDetailsNote =>
      'These details appear on your advertiser page and build trust with buyers';

  @override
  String get advertiserNameTitle => 'What\'s your name?';

  @override
  String get advertiserNameSubtitle =>
      'Before you post, we only need your name';

  @override
  String get advertiserNameHelper => 'Shown on your ads as the advertiser name';

  @override
  String addAdSubcategoryTitle(String name) {
    return 'Inside «$name»';
  }

  @override
  String addAdSubcategoryAll(String name) {
    return 'All $name';
  }

  @override
  String get accountNoName => 'ETMAM user';

  @override
  String get errorFallbackTitle => 'Something went wrong showing this page';

  @override
  String get errorFallbackAction => 'Back to home';

  @override
  String get categoryCarsHint => 'Cars & distinctive plates';

  @override
  String get categoryElectronicsHint => 'Phones, laptops, devices';

  @override
  String get categoryAnimalsHint => 'Horses, camels, birds';

  @override
  String get motivationalTitle => 'Etmam 💜';

  @override
  String get motivationalChannelName => 'Motivation from Etmam';

  @override
  String get motivationalChannelDescription =>
      'A motivational message from Etmam every 10 minutes';

  @override
  String get motivationalMessage1 =>
      'Your next deal could be one listing away! Post your ad now 🚀';

  @override
  String get motivationalMessage2 =>
      'New projects just landed on Etmam. See them first 👀';

  @override
  String get motivationalMessage3 =>
      'Auctions are live! Bid on the project you like 🔨';

  @override
  String get motivationalMessage4 =>
      'Every big deal starts with a small step. Take yours on Etmam ✨';

  @override
  String get motivationalMessage5 =>
      'Verify your account so buyers and sellers trust you more ✅';

  @override
  String get motivationalMessage6 =>
      'Have a project to sell? Thousands of investors are looking 💼';

  @override
  String get motivationalMessage7 =>
      'New cars, distinctive plates and electronics are waiting on Etmam 🚗';

  @override
  String get motivationalMessage8 =>
      'Don\'t miss out! Some auctions end today ⏳';
}
