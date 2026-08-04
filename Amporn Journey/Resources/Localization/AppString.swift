import Foundation

enum AppStrings {
    enum Key: String {
        // Settings
        case settingsTitle, settingsSectionAbout, settingsSectionAppInfo, settingsSectionAccount
        case settingsLanguage, settingsTheme, settingsVersion, settingsLogout

        // Shared auth
        case authEmail, authPassword, authName, authConfirmPassword
        case authOr, authContinueGoogle, authLogin, authSignUp
        case authCancel, authClose

        // Login
        case loginWelcomeTitle, loginWelcomeSubtitle
        case loginForgotPassword, loginNoAccount, loginSignUpLink

        // Sign Up
        case signUpTitle, signUpSubtitle, signUpHaveAccount, signUpLoginLink
        case signUpAgreePrefix, signUpTermsLink

        // Forgot
        case forgotTitle, forgotSubtitle, forgotSendLink, forgotSuccess
        case forgotEnterEmail, forgotInvalidEmail

        // Terms
        case termsTitle

        // Tabs
        case tabTrips, tabDiary, tabProfile, tabSettings

        // Trips home
        case tripsTitle, tripsMapTitle
        case tripsList, tripsMap
        case tripsSearchPlaceholder
        case tripsNewTrip
        case tripsFavorites

        // Trip detail / shared
        case tripNotes, tripMemories, tripPhotos
        case tripEdit, tripDelete, tripBack
        case commonCancel, commonSave, commonNext, commonBack
        case commonDiscard, commonKeepEditing, commonMore

        // New Trip
        case newTripTitle
        case newTripStepPhotos, newTripStepInfo, newTripStepLocation, newTripStepReview
        case newTripStepOf
        case newTripAddPhotos, newTripAddMore
        case newTripLocationSearchPlaceholder
        case newTripLocationTapHint
        case newTripLocationFinding
        case newTripLocationNoResults

        // Edit Trip
        case editTripTitle, editTripSave

        // Diary
        case diaryTitle
        case diaryFilterAll, diaryFilterFavorites

        // Profile
        case profileTitle
        case profileEmail, profileMemberSince, profileDateOfBirth, profileBio
        case profileEditA11y
        case profileCompleteTitle, profileEditTitle
        case profileSave, profileSaveContinue, profileDone, profileLogOut

        // Empty states (Task 10.5)
        case emptyTripsTitle
        case emptyTripsSubtitle
        case emptyTripsFavorites
        case emptyTripsMapTitle
        case emptyTripsMapSubtitle
        case emptyDiaryTitle
        case emptyDiarySubtitle
        case emptyDiaryFavorites

        // Errors (Task 10.5)
        case errorFillAllFields
        case errorInvalidEmail
        case errorPasswordTooShort
        case errorPasswordsDoNotMatch
        case errorAgreeTerms
        case errorCouldNotStartSession
        case errorGooglePresent
        case errorInvalidEmailOrPassword
        case errorEmailAlreadyInUse
        case errorNetwork
        case errorNoSignedInUser
        case errorUserNotFound
        case errorCompleteProfileFields
        case errorEditProfileFields
        case errorAddPhoto
        case errorTitleCountry
        case errorSelectLocation
        case errorLocationGeocodeFailed
        case errorLocationSearchFailed
        case errorDraftIncomplete
        case errorWrongStep
        case errorTripNotFound
        case alertDiscardTitle
        case alertDiscardMessage
        case alertDeleteTripTitle
    }

    static func string(_ key: Key, language: AppLanguage) -> String {
        if let value = settingsString(key, language: language) { return value }
        if let value = authString(key, language: language) { return value }
        if let value = mainUIString(key, language: language) { return value }
        if let value = emptyString(key, language: language) { return value }
        if let value = errorString(key, language: language) { return value }
        return key.rawValue
    }
}
