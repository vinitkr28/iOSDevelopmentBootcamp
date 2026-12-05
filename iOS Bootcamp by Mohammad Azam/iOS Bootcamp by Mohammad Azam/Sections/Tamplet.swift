//
//  Tamplet.swift
//  HelloSwiftUI
//
//  Created by Vinit Kumar on 20/11/26.

let sections = [
    Section(id: 1, title: "Section 01", name: "Sections 01", description: ""),
    Section(id: 2, title: "Section 02", name: "Sections 02", description: ""),
    Section(id: 3, title: "Section 03", name: "Sections 03", description: ""),
    Section(id: 4, title: "Section 04", name: "Sections 04", description: ""),
    Section(id: 5, title: "Section 05", name: "Sections 05", description: ""),
    Section(id: 6, title: "Section 06", name: "Sections 06", description: ""),
    Section(id: 7, title: "Section 07", name: "Sections 07", description: ""),
    Section(id: 8, title: "Section 08", name: "Sections 08", description: ""),
    Section(
        id: 9,
        title: "Section 09",
        name: "Getting Started",
        description: "",
        subSections: [
            "32. Hello SwiftUI",
            "33. Customizing Text and Combining Views Using Stacks",
            "34. Displaying Images",
        ]
    ),
    Section(id: 10, title: "Section 10", name: "Hike", description: ""),
    Section(
        id: 11,
        title: "Section 11",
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
        title: "Section 12",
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
        title: "Section 13",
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
        title: "Section 14",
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
        title: "Section 15",
        name: "Coffee Order App 1",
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
        title: "Section 16",
        name: "Coffee Order App 2",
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
        title: "Section 17",
        name: "Coffee Order App 3",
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
        title: "Section 18",
        name: "Budget App 1",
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
        title: "Section 19",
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
        title: "Budget App 3",
        name: "Sections 18",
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
        title: "Section 21",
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
        title: "Section 22",
        name: "Combined Framework 2",
        description: "Combined Framework: Publishers and Subscribers",
        subSections: [
            "105. Creating and working with Publishers",
            "106. Subscribing to Publishers",
            "107. Handling subscription lifecycles",
            "108. Error handling and completion",
        ]
    ),
    Section(id: 23, title: "Section 23", name: "Sections 18", description: ""),
    Section(id: 24, title: "Section 24", name: "Sections 18", description: ""),
    Section(id: 25, title: "Section 25", name: "Sections 18", description: ""),
    Section(id: 26, title: "Section 26", name: "Sections 18", description: ""),
    Section(id: 27, title: "Section 27", name: "Sections 18", description: ""),
    Section(id: 28, title: "Section 28", name: "Sections 18", description: ""),
    Section(id: 29, title: "Section 29", name: "Sections 18", description: ""),
    Section(id: 30, title: "Section 30", name: "Sections 18", description: ""),
    Section(id: 31, title: "Section 31", name: "Sections 18", description: ""),
    Section(id: 32, title: "Section 32", name: "Sections 18", description: ""),
    Section(id: 33, title: "Section 33", name: "Sections 18", description: ""),
    Section(id: 34, title: "Section 34", name: "Sections 18", description: ""),
    Section(id: 35, title: "Section 35", name: "Sections 18", description: ""),
    Section(id: 36, title: "Section 36", name: "Sections 18", description: ""),
    Section(id: 37, title: "Section 37", name: "Sections 18", description: ""),
    Section(id: 38, title: "Section 38", name: "Sections 18", description: ""),
    Section(id: 39, title: "Section 39", name: "Sections 18", description: ""),
    Section(id: 40, title: "Section 40", name: "Sections 18", description: ""),
    Section(id: 41, title: "Section 41", name: "Sections 18", description: ""),
    Section(id: 42, title: "Section 42", name: "Sections 18", description: ""),
    Section(id: 43, title: "Section 43", name: "Sections 18", description: ""),
    Section(id: 44, title: "Section 44", name: "Sections 18", description: ""),
    Section(id: 45, title: "Section 45", name: "Sections 18", description: ""),
    Section(id: 46, title: "Section 46", name: "Sections 18", description: ""),
    Section(id: 47, title: "Section 47", name: "Sections 18", description: ""),
    Section(id: 48, title: "Section 48", name: "Sections 18", description: ""),
    Section(id: 49, title: "Section 49", name: "Sections 18", description: ""),
    Section(id: 50, title: "Section 50", name: "Sections 18", description: ""),
    Section(id: 51, title: "Section 51", name: "Sections 18", description: ""),
    Section(id: 52, title: "Section 52", name: "Sections 18", description: ""),
    Section(id: 53, title: "Section 53", name: "Sections 18", description: ""),
    Section(id: 54, title: "Section 54", name: "Sections 18", description: ""),
    Section(id: 55, title: "Section 55", name: "Sections 18", description: ""),
    Section(id: 56, title: "Section 56", name: "Sections 18", description: ""),
    Section(id: 57, title: "Section 57", name: "Sections 18", description: ""),
    Section(id: 58, title: "Section 58", name: "Sections 18", description: ""),
    Section(id: 59, title: "Section 59", name: "Sections 18", description: ""),
    Section(id: 60, title: "Section 60", name: "Sections 18", description: ""),
    Section(id: 61, title: "Section 61", name: "Sections 18", description: ""),
]
