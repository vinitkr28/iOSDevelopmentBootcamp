//
//  Tamplet.swift
//  HelloSwiftUI
//
//  Created by Vinit Kumar on 20/11/26.

let sections = [
    Section(
        id: 1,
        title: "01.",
        name: "Introduction",
        description: "Introduction",
        subSections: [
            "1. Introduction",
            "2. IMPORTANT: Migrating Glitch API to Heroku",
            "3. Exercise Files",
        ]
    ),
    Section(
        id: 2,
        title: "02.",
        name: "Swift Basics",
        description: "Swift Fundamentals - Swift Basics",
        subSections: [
            "4. Setting up your development environment (Xcode)",
            "5. Variables and Constants",
            "6. Operators and Expressions",
            "7. Strings and String Interpolation",
        ]
    ),
    Section(
        id: 3,
        title: "03.",
        name: "Control Flow",
        description: "Swift Fundamentals - Control Flow",
        subSections: [
            "8. Conditional Statements",
            "9. Switch Statements",
            "10. Loops",
        ]
    ),
    Section(
        id: 4,
        title: "04.",
        name: "Functions and Closures",
        description: "Swift Fundamentals - Functions and Closures",
        subSections: [
            "11. Defining and Using Functions",
            "12. Closures",
        ]
    ),
    Section(
        id: 5,
        title: "05.",
        name: "Optionals",
        description: "Swift Fundamentals - Optionals",
        subSections: [
            "13. Nil-Coalescing Operator",
            "14. Optional Chaining",
            "15. Force Unwrapping",
            "16. Implicitly Unwrapped Optionals",
            "17. Optional Mapping and Flat Mapping",
        ]
    ),
    Section(
        id: 6,
        title: "06.",
        name: "Generics",
        description: "Swift Fundamentals - Generics",
        subSections: [
            "18. Associated Types",
            "19. Generic Functions",
            "20. Generic Structs and Classes",
            "21. Constraints on Generic Types",
        ]
    ),
    Section(
        id: 7,
        title: "07.",
        name: "Protocols",
        description: "Swift Fundamentals - Protocols",
        subSections: [
            "22. Protocol Inheritance",
            "23. Protocol Composition",
            "24. Using Protocols as Types",
            "25. Protocol Extensions",
        ]
    ),
    Section(
        id: 8,
        title: "08.",
        name: "Enumeration",
        description: "Swift Fundamentals - Enumeration",
        subSections: [
            "26. Raw Values",
            "27. Associated Values",
            "28. Nested Enums",
            "29. Enums with Protocol Conformance",
            "30. Enum with Static Functions",
            "31. Enums with Computed Properties",
        ]
    ),
    Section(
        id: 9,
        title: "09.",
        name: "Getting Started",
        description: "Swift Fundamentals - Getting Started",
        subSections: [
            "32. Hello SwiftUI",
            "33. Customizing Text and Combining Views Using Stacks",
            "34. Displaying Images",
        ]
    ),
    Section(
        id: 10,
        title: "10.",
        name: "Building List and Navigation",
        description: "Swift Fundamentals - Building List and Navigation",
        subSections: [
            "35. Displaying Hikes in a SwiftUI List",
            "36. Adding Navigation",
            "37. Implementing Hike Detail Screen",
            "38. Adding Tap and Zooming Animation",
        ]
    ),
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
        name: "MV Pattern: Budget App",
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
    Section(
        id: 31,
        title: "31.",
        name: "Core Data: Budget App",
        description:
            "Core Data: Budget App - Setting Up and Adding Budget Categories",
        subSections: [
            "148. What are we building?",
            "149. Setting Up Core Data Stack",
            "150. Adding Budget Category Model",
            "151. Building the User Interface",
            "152. Configuring Data for the Previews",
            "153. Saving Budget",
            "154. Displaying All Budgets on Screen",
        ]
    ),
    Section(
        id: 32,
        title: "32.",
        name: "Core Data: Budget App",
        description: "Core Data: Budget App - Adding Expenses Relationship",
        subSections: [
            "155. Understanding One to Many Relationship",
            "156. Adding Expense Entity and Configuring One to Many Relationship",
            "157. Implementing BudgetDetailScreen",
            "158. Adding Expense to a Budget",
            "159. Displaying Expenses",
            "160. Displaying Total and Remaining",
            "161. NOTE: Refactoring Total and Remaining",
            "162. Deleting Expense",
        ]
    ),
    Section(
        id: 33,
        title: "33.",
        name: "Core Data: Budget App",
        description: "Core Data: Budget App - Adding Tags Relationship",
        subSections: [
            "163. Understanding Many to Many Relationship",
            "164. Implementing Tag Model",
            "165. Seeding Tags into the Database",
            "166. Implement TagsView to Display and Select Tags",
            "167. Assigning Tags to Expense",
            "168. Displaying Tags for Expenses",
        ]
    ),
    Section(
        id: 34,
        title: "34.",
        name: "Core Data: Budget App - Filtering",
        description: "Core Data: Budget App - Filtering",
        subSections: [
            "169. Filtering by Tags",
            "170. Adding Expenses for Xcode Previews",
            "171. Filtering by Price",
            "172. Filtering by Title",
            "173. Filter by Date",
            "174. Implementing Sorting",
            "175. Refactoring",
            "176. Navigating to Filter Screen, Total Budget and Adding ContentUnavailableView",
        ]
    ),
    Section(
        id: 35,
        title: "35.",
        name: "Core Data: Migrations",
        description: "Core Data: Migrations",
        subSections: [
            "177. What are Migrations?",
            "178. Simple Migration",
            "179. FIX - Budget Spent Property",
            "180. Custom Migration (Understanding the Scenario)",
            "181. Custom Migration (Performing Migration)",
            "182. Rollback Changes",
        ]
    ),
    Section(
        id: 36,
        title: "36.",
        name: "Updating Expenses",
        description: "Core Data: Updating Expenses",
        subSections: [
            "183. Updating Expenses Option 1",
            "184. Updating Expenses Options 2",
            "185. Updating Expenses Option 3",
        ]
    ),
    Section(
        id: 37,
        title: "37.",
        name: "Syncing Core Data with CloudKit",
        description: "Syncing Core Data with CloudKit",
        subSections: [
            "186. Configuring iCloud",
            "187. Fixing Issues and Following iCloud Requirements for Core Data Models",
            "188. Checking Expense Title is Unique",
            "189. FIX - Expense Exist Function",
            "190. Demo of iCloud Integration on iPhone and iPad",

        ]
    ),
    Section(
        id: 38,
        title: "38.",
        name: "Core Data: Transformable Types",
        description: "Core Data: Transformable Types",
        subSections: [
            "191. Understanding the Starter Project",
            "192. Adding the Data Model",
            "193. Saving Room",
            "194. Implementing Transformer",
            "195. Displaying all Rooms",
        ]
    ),
    Section(
        id: 39,
        title: "39.",
        name: "Getting Started",
        description: "SwiftData Getting Started",
        subSections: [
            "196. Saving a Movie",
            "197. Fetching and Displaying Movies",
            "198. Debugging SwiftData",
            "199. Deleting a Movie",
            "200. Updating a Movie",
            "201. Resources",
        ]
    ),
    Section(
        id: 40,
        title: "40.",
        name: "One-to-Many Relationship",
        description: "SwiftData: One-to-Many Relationship",
        subSections: [
            "202. NOTE: Xcode 15 Beta 6 Changes",
            "203. Understanding One-to-Many Relationship",
            "204. Adding Review Model and Configuring Relationship",
            "205. Saving Review",
            "206. NOTE: context.save vs context.insert",
            "207. Displaying all Reviews for a Movie",
            "208. Deleting Review",
            "209. FIX: Deleting Review",
        ]
    ),
    Section(
        id: 41,
        title: "41.",
        name: "Many-to-Many Relationship",
        description: "SwiftData: Many-to-Many Relationship",
        subSections: [
            "210. Understanding Many-to-Many Relationship",
            "211. Adding Actor Model and Configuring Relationship",
            "212. Saving a New Actor",
            "213. Displaying All Actors",
            "214. Selecting Actors When Adding a New Movie",
            "215. Displaying Actors for a Movie",
            "216. Allowing Existing Actors to Select their Movies",
            "217. FIX - Adding Movie After Deleting Causes an Error",
        ]
    ),
    Section(
        id: 42,
        title: "42.",
        name: "Understanding Quiries",
        description: "SwiftData: Understanding Quiries",
        subSections: [
            "218. IMPORTANT: Xcode 15 Updates for @Relationship and @Query",
            "219. Understanding @Query Property Wrapper",
            "220. Implementing Enum Based Sheets",
            "221. Creating the User Interface to Support Filter Screen",
            "222. Filter by Movie Title",
            "223. NOTE: Update about @Transient Macro",
            "224. Using @Transient Macro to Display Actors and Reviews Count for a Movie",
            "225. Filter by Reviews Count",
            "226. Filter by Actors Count",
        ]
    ),

    Section(
        id: 43,
        title: "43.",
        name: "Versioning/Migrations",
        description: "SwiftData: Versioning/Migrations",
        subSections: [
            "227. What is Versioning?",
            "228. Xcode 15 Beta 5 - Changes",
            "229. Custom Migration (Unique Constraint on Movie Names)",
            "230. Lightweight Migration (Changing Property Names)",
        ]
    ),

    Section(
        id: 44,
        title: "44.",
        name: "Presisting Genre and Performing Filters Based by Genre",
        description:
            "SwiftData: Presisting Genre and Performing Filters Based by Genre",
        subSections: [
            "231. Understanding the Starter Project",
            "232. Implementing Genre Model",
            "233. Saving Genre",
            "234. Filtering Movies Based on Genre (Discovering Issues with Genre Enum)",
            "235. Filtering Movies Based on Genre (Using GenreId for Filter)",
            "236. Filtering Movies and Persisting State of the Filters",
        ]
    ),
    Section(
        id: 45,
        title: "45.",
        name: "Presisting and Displaying Transformable Properties in SwiftData",
        description:
            "SwiftData: Presisting and Displaying Transformable Properties in SwiftData",
        subSections: [
            "237. What we will be building?",
            "238. Implementing the Room Model",
            "239. Implementing UIColorTransformer",
            "240. Setting Up User Interface (ColorSelector)",
            "241. Persisting Room Using SwiftData",
            "242. Displaying All Rooms",
        ]
    ),
    Section(
        id: 46,
        title: "46.",
        name: "Testing",
        description: "SwiftData: Testing",
        subSections: [
            "243. Understanding the Starter Project",
            "244. Setting Up Test Project and Writing Your First Test",
            "245. Writing Tests to Calculate Budget Total and Remaining Amount",
            "246. Setting Up Project for End-to-End Testing",
            "247. Writing End-to-End Test for BudgetCategory and Transaction Flow",
        ]
    ),
    Section(
        id: 47,
        title: "47.",
        name: "Syncing Data with iCloud Using CloudKit",
        description: "SwiftData: Syncing Data with iCloud Using CloudKit",
        subSections: [
            "248. What we will be building?",
            "249. Persisting and Displaying Vegetables",
            "250. Adding Notes Relationship",
            "251. Managing Xcode Previews and Displaying Notes for Vegetable",
            "252. Configuring CloudKit",
            "253. Resolving CloudKit Errors",
            "254. Live Syncing for Vegetables and Notes",
        ]
    ),
    Section(
        id: 48,
        title: "48.",
        name: "Integrating SwiftData with UIKit Applications",
        description: "SwiftData: Integrating SwiftData with UIKit Applications",
        subSections: [
            "255. Apple's Documentation on Using Non SwiftUI Framework",
            "256. Tour of the Starter Project",
            "257. Setting Up the Model Container",
            "258. Adding a New Todo Item",
            "259. Displaying Todo Items",
        ]
    ),
    Section(
        id: 49,
        title: "49.",
        name: "Storing Binary Data Using SwiftData",
        description: "SwiftData: Storing Binary Data Using SwiftData",
        subSections: [
            "260. Tour of the Starter Project",
            "261. Saving Binary Data (Images)",
            "262. Displaying Images",
            "263. Behind the Scenes (Debugging SwiftData)",
            "264. Credit for Images",
        ]
    ),

    Section(
        id: 50,
        title: "50.",
        name: "Getting Started",
        description: "MapKit: Getting Started",
        subSections: [
            "265. Displaying Map",
            "266. Adding Marker to the Map",
            "267. Adding Custom Annotation to the Map",
            "268. Configuring Different Map Styles",
        ]
    ),
    Section(
        id: 51,
        title: "51.",
        name: "User Location",
        description: "MapKit: User Location",
        subSections: [
            "269. Displaying User's Current Location",
            "270. Refactoring",
            "271. Zooming into the Current User's Location",
            "272. NOTE: Errors in the Output Window",
            "273. Configuring App for Always Authorization",
            "274. Dynamically Setting the Camera to Different Positions",
            "275. Adding UserLocationButton, Compass and ScaleView to the Map",
            "276. Simulating Locations in iPhone Simulator",
            "277. FIX: Implementing CLLocationManager Authorization Event",
        ]
    ),
    Section(
        id: 52,
        title: "52.",
        name: "Finding User's Location and Setting Up Interface",
        description:
            "MapKit: NearMe App - Finding User's Location and Setting Up Interface",
        subSections: [
            "278. What we will be building?",
            "279. Adding Map and Search TextField",
            "280. Implementing LocationManager",
            "281. Implementing LocationError",
            "282. Displaying User's Location",
            "283. Zooming into User's Location",
        ]
    ),
    Section(
        id: 53,
        title: "53.",
        name: "Finding Places Nearby Using MKLocalSearch",
        description:
            "MapKit: NearMe App - Finding Places Nearby Using MKLocalSearch",
        subSections: [
            "284. Adding MKLocalSearch Function to Search Nearby Places",
            "285. Displaying Search Results on the Map",
            "286. Displaying Search Results in a List",
            "287. Previewing MapItem Data",
        ]
    ),
    Section(
        id: 54,
        title: "54.",
        name: "Showing Place Details & Drawing Route on Map",
        description:
            "MapKit: NearMe App - Showing Place Details & Drawing Route on Map",
        subSections: [
            "288. Implementing SearchOptionView",
            "289. Refactoring",
            "290. Sorting Places Based on Distance",
            "291. Displaying Distance Values in PlaceView",
            "292. Selecting MapItem and Implementing Display Modes",
            "293. Implementing SelectedPlaceDetailView",
        ]
    ),
    Section(
        id: 55,
        title: "55.",
        name: "Routing, ActionButtons and LookAroundPreview",
        description:
            "MapKit: NearMe App - Routing, ActionButtons and LookAroundPreview",
        subSections: [
            "294. Selecting MapItem Using PlaceListView",
            "295. Implementing LookAroundPreview",
            "296. Adding Route",
            "297. Hiding the LookAroundPreview Based on Selected Presentation Detent",
        ]
    ),
    Section(
        id: 56,
        title: "56.",
        name: "Adding Action Buttons",
        description: "MapKit: NearMe App - Adding Action Buttons",
        subSections: [
            "298. Adding ActionButtons to the SelectedPlaceDetailView",
            "299. Opening Destination in Apple Maps",
            "300. Implementing Call Button",
            "301. Resource: Hiding the Call Button When Phone Number is Not Available",
        ]
    ),
    Section(
        id: 57,
        title: "57.",
        name: "Setup and Displaying Annotations on the Map",
        description:
            "MapKit: Restroom Finder - Setup and Displaying Annotations on the Map",
        subSections: [
            "302. What we will be building?",
            "303. Refuge Restrooms API",
            "304. Downloading the Starter Project",
            "305. Implementing Restroom Model",
            "306. Implementing HTTP Client",
            "307. Adding HTTP Client to Environment Values",
            "308. Displaying Markers on the Map",
            "309. Mocking HTTP Client",
            "310. Displaying Custom Annotations on the Map",
            "311. Searching Restrooms based on Region",
            "312. Implementing RestroomDetailView",
            "313. Showing Amenities for Restrooms",
            "314. Open Maps for Directions",
        ]
    ),
    Section(
        id: 58,
        title: "58.",
        name: "",
        description: "MapKit: Region Monitoring Using CLMonitor",
        subSections: [
            "315. Understanding the Starter Project",
            "316. Creating Regions Using MapCircle",
            "317. Start Monitoring Regions",
            "318. Updating User Interface When Entered into Region",
        ]
    ),

    Section(id: 59, title: "59.", name: "", description: ""),
    Section(id: 60, title: "60.", name: "", description: ""),
    Section(id: 61, title: "61.", name: "", description: ""),
]
