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
  String get splashTagline => 'The Gulf\'s business opportunities platform';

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
  String get loginSubtitle => 'Log in with your phone number and password';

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
      'We\'ll ask for the rest (email, WhatsApp, ID) when you post or bid for the first time.';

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
    return 'Hi $name';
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
}
