//
//  Tamplet.swift
//  HelloSwiftUI
//
//  Created by Vinit Kumar on 20/11/26.

let sections = [
    Section(id: 1, title: "01.", name: "Sections 01", description: ""),
    Section(id: 2, title: "02.", name: "Sections 02", description: ""),
    Section(id: 3, title: "03.", name: "Sections 03", description: ""),
    Section(id: 4, title: "04.", name: "Sections 04", description: ""),
    Section(id: 5, title: "05.", name: "Sections 05", description: ""),
    Section(id: 6, title: "06.", name: "Sections 06", description: ""),
    Section(id: 7, title: "07.", name: "Sections 07", description: ""),
    Section(id: 8, title: "08.", name: "Sections 08", description: ""),
    Section(
        id: 9,
        title: "09.",
        name: "Getting Started",
        description: "",
        subSections: [
            "32. Hello SwiftUI",
            "33. Customizing Text and Combining Views Using Stacks",
            "34. Displaying Images",
        ]
    ),
    Section(id: 10, title: "10.", name: "Hike", description: ""),
    Section(
        id: 11,
        title: "11.",
        name: "State and Binding",
        description: "SwiftUI Fundamentals: Understanding State and Binding",
        subSections: [
            "39. Introduction to @State", "40. More Examples of @State",
            "41. List and SwiftUI", "42. Filtering List Using Searchable",
            "43. Understanding and Implementing @Binding",
            "44. Understanding @EnvironmentObject (Pre iOS 17)",
            "45. Using @Environment",
        ]
    ),
    Section(
        id: 12,
        title: "12.",
        name: "Weather App",
        description: "Implementing Weather App Using Web API and MV Pattern",
        subSections: [
            "46. What we will be building?",
            "47. Register with OpenWeatherMap Service",
            "48. Implementing Client Models or Data Transfer Objects",
            "49. Implementing Endpoints",
            "50. Implementing GeocodingClient",
            "51. Implementing WeatherClient",
            "52. Refactoring and Displaying Weather on the Screen",
        ]
    ),
    Section(
        id: 13,
        title: "13.",
        name: "MV Pattern: Getting Started",
        description: "MV Pattern: Getting Started",
        subSections: [
            "53. Understanding MVVM Pattern",
            "54. MVVM in WPF vs SwiftUI",
            "55. Limitations of MVVM in SwiftUI",
            "56. Resources",
            "57. Consuming JSON and Displaying Products on Screen Using MVVM",
            "58. Consuming JSON and Displaying Products on Screen Using MV Pattern",
        ]
    ),
    Section(
        id: 14,
        title: "14.",
        name: "MV Pattern: Validation",
        description: "MV Pattern: Validation",
        subSections: [
            "59. Simple Form Validation",
            "60. Form Validation with Error Messages and LoginFormError",
            "61. Form Validation with View Model",
            "62. Form Validation with Summary Messages",
        ]
    ),
    Section(
        id: 15,
        title: "15.",
        name: "Coffee Order App",
        description:
            "MV Pattern: Coffee Order App - Getting Started and Displaying Orders",
        subSections: [
            "63. What we will be building?",
            "64. Understanding the App Architecture",
            "65. Tour of the Server",
            "66. Resource: TEST Server Endpoints",
            "67. Resource: PROD Server Endpoints",
            "68. Implementing Webservice and Order Model",
            "69. Implementing CoffeeModel Aggregate Root",
            "70. Displaying All Coffee Orders",
        ]
    ),
    Section(
        id: 16,
        title: "16.",
        name: "Coffee Order App",
        description:
            "MV Pattern: Coffee Order App - End to End Testing and Adding New Coffee Orders",
        subSections: [
            "71. Configuring App Environment for Testing",
            "72. Writing End-to-End Testing for No Orders Found",
            "73. Implementing Webservice to Place an Order",
            "74. Implementing Add New Order View",
            "75. Validating New Order",
            "76. Placing an Order",
            "77. Writing End-to-End Test for Placing an Order",
        ]
    ),
    Section(
        id: 17,
        title: "17.",
        name: "Coffee Order App",
        description:
            "MV Pattern: Coffee Order App - Updating and Deleting Orders",
        subSections: [
            "78. Implementing Delete Order",
            "79. Writing End-to-End Test for Deleting an Order",
            "80. Implementing Update Order Webservice and CoffeeModel",
            "81. Implementing OrderDetailView",
            "82. Implementing Update Order User Interface",
            "83. Writing End-to-End Test for Updating an Existing Order",
        ]
    ),
    Section(
        id: 18,
        title: "18.",
        name: "Budget App",
        description:
            "MV Pattern: Budget App - Setting Up Core Data and Adding Budget Categories",
        subSections: [
            "84. What we will be building?",
            "85. Creating Core Data Models",
            "86. Setting Up the Core Data Manager",
            "87. Adding a New Budget Category",
            "88. Displaying Budget Categories",
            "89. Implementing BudgetListView",
            "90. Deleting a Budget Category",
            "91. Preview, Dismiss and Refactoring",
        ]
    ),
    Section(
        id: 19,
        title: "19.",
        name: "Budget App 2",
        description: "MV Pattern: Budget App - Adding Transactions",
        subSections: [
            "92. Creating the Transaction Core Data Model",
            "93. Implementing BudgetDetailView",
            "94. Saving a Transaction",
            "95. Displaying All Transactions",
            "96. Displaying Remaining and Overspending Amounts",
        ]
    ),
    Section(
        id: 20,
        title: "20.",
        name: "Budget App 3",
        description:
            "MV Pattern: Budget App - Editing Budget Categories and Deleting Transactions",
        subSections: [
            "97. Deleting a Transaction",
            "98. Resources",
            "99. Implementing Sheet Action",
            "100. Updating the Budget Category",
            "101. Refactoring and Completing the App",
        ]
    ),
    Section(
        id: 21,
        title: "21.",
        name: "Combined Framework 1",
        description: "Combined Framework: Introduction",
        subSections: [
            "102. What is Reactive programming?",
            "103. Overview of Combine Framework",
            "104. Key concepts: Publishers, Subscribers, Operators, and Subjects",
        ]
    ),
    Section(
        id: 22,
        title: "22.",
        name: "Combined Framework 2",
        description: "Combined Framework: Publishers and Subscribers",
        subSections: [
            "105. Creating and working with Publishers",
            "106. Subscribing to Publishers",
            "107. Handling subscription lifecycles",
            "108. Error handling and completion",
        ]
    ),
    Section(
        id: 23,
        title: "23.",
        name: "Combine Framework: Operators",
        description: "Combine Framework: Operators",
        subSections: [
            "109. Transformation operators (map, flatMap, merge, etc.)",
            "110. Filtering operators (filter, compactMap, debounce, etc.)",
            "111. Combining operators (combineLatest, zip, switchToLatest, etc.)",
            "112. Error handling operators (catch, replaceError, retry, etc.)",
        ]
    ),
    Section(
        id: 24,
        title: "24.",
        name: "Combine Framework: Subjects",
        description: "Combine Framework: Subjects",
        subSections: [
            "113. Understanding Subjects in Combine (PassthroughSubject and CurrentValueSubject)",
            "114. Creating custom Subjects",
            "115. WeatherClient Using Subjects",
        ]
    ),
    Section(
        id: 25,
        title: "25.",
        name: "Combine Framework: Networking",
        description: "Combine Framework: Networking",
        subSections: [
            "116. Making network requests with Combine",
            "117. Error handling and retries",
            "118. Combining multiple network requests",
        ]
    ),
    Section(
        id: 26,
        title: "26.",
        name: "Combine Framework: UIKit",
        description: "",
        subSections: [
            "119. Registering for OMDB API",
            "120. Tour of the starter project",
            "121. Implementing Movie Model",
            "122. Implementing HTTPClient",
            "123. Implementing MovieListViewModel",
            "124. Integrating MovieListViewModel with MoviesViewController",
            "125. Setting up search publisher",
        ]
    ),
    Section(
        id: 27,
        title: "27.",
        name: "Combine: SwiftUI",
        description: "Combine: SwiftUI",
        subSections: [
            "126. Tour of the starter project",
            "127. Building the User Interface and passing httpClient as dependency",
            "128. Setting up publisher and loading movies",
        ]
    ),
    Section(
        id: 28,
        title: "28.",
        name: "Combine: Custom operators, debugging and testing",
        description:
            "Combine: Custom operators, debugging and testing combine code",
        subSections: [
            "129. Custom operators",
            "130. Custom operators with parameters",
            "131. Combining operators",
            "132. Debugging Combine code",
            "133. Testing Combine code",
            "134. Testing Combine code (HTTPClient)",
        ]
    ),
    Section(
        id: 29,
        title: "29.",
        name: "Core Data: Getting Started",
        description: "Core Data: Getting Started",
        subSections: [
            "135. What is Core Data?",
            "136. Core Data Stack",
            "137. Core Data Models",
        ]
    ),
    Section(
        id: 30,
        title: "30.",
        name: "Core Data: Data Management",
        description: "Core Data: Data Management",
        subSections: [
            "138. What we will be building?",
            "139. Creating the TodoItem Model Using Core Data Editor",
            "140. Implementing CoreDataProvider",
            "141. Resource: Core data | automatically generated String and Date attributes are opt",
            "142. Creating and Saving Data",
            "143. Fetching Data",
            "144. Marking TodoItem Complete and Incomplete",
            "145. Updating Title of TodoItem Using In-Place Editing",
            "146. Using ContentUnavailableView",
            "147. Deleting Data",
        ]
    ),
    Section(id: 31, title: "31.", name: "Sections 18", description: ""),
    Section(id: 32, title: "32.", name: "Sections 18", description: ""),
    Section(id: 33, title: "33.", name: "Sections 18", description: ""),
    Section(id: 34, title: "34.", name: "Sections 18", description: ""),
    Section(id: 35, title: "35.", name: "Sections 18", description: ""),
    Section(id: 36, title: "36.", name: "Sections 18", description: ""),
    Section(id: 37, title: "37.", name: "Sections 18", description: ""),
    Section(id: 38, title: "38.", name: "Sections 18", description: ""),
    Section(id: 39, title: "39.", name: "Sections 18", description: ""),
    Section(id: 40, title: "40.", name: "Sections 18", description: ""),
    Section(id: 41, title: "41.", name: "Sections 18", description: ""),
    Section(id: 42, title: "42.", name: "Sections 18", description: ""),
    Section(id: 43, title: "43.", name: "Sections 18", description: ""),
    Section(id: 44, title: "44.", name: "Sections 18", description: ""),
    Section(id: 45, title: "45.", name: "Sections 18", description: ""),
    Section(id: 46, title: "46.", name: "Sections 18", description: ""),
    Section(id: 47, title: "47.", name: "Sections 18", description: ""),
    Section(id: 48, title: "48.", name: "Sections 18", description: ""),
    Section(id: 49, title: "49.", name: "Sections 18", description: ""),
    Section(id: 50, title: "50.", name: "Sections 18", description: ""),
    Section(id: 51, title: "51.", name: "Sections 18", description: ""),
    Section(id: 52, title: "52.", name: "Sections 18", description: ""),
    Section(id: 53, title: "53.", name: "Sections 18", description: ""),
    Section(id: 54, title: "54.", name: "Sections 18", description: ""),
    Section(id: 55, title: "55.", name: "Sections 18", description: ""),
    Section(id: 56, title: "56.", name: "Sections 18", description: ""),
    Section(id: 57, title: "57.", name: "Sections 18", description: ""),
    Section(id: 58, title: "58.", name: "Sections 18", description: ""),
    Section(id: 59, title: "59.", name: "Sections 18", description: ""),
    Section(id: 60, title: "60.", name: "Sections 18", description: ""),
    Section(id: 61, title: "61.", name: "Sections 18", description: ""),
]
