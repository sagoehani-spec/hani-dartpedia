import 'dart:io';
import 'package:cli/url.dart';

void searchWikipedia(List<String>? arguments) async {
  final String articleTitle; // Declare a variable to hold the article title

  if (arguments == null || arguments.isEmpty) {
    print('Please provide an article title.'); // Prompt the user to provide an article title if none is given
    final inputFromStdin = stdin.readLineSync(); // Read user input from standard input (stdin)
    
    if (inputFromStdin == null || inputFromStdin.isEmpty) {
      print('No article title provided. Exiting.'); // Exit the function if no article title is provided
      return;
    }

    articleTitle = inputFromStdin; // Assign the user-provided input to the articleTitle variable
  } else {
    articleTitle = arguments.join(' '); // Join the provided arguments into a single string to form the article title
  }

  print('Looking up articles about "$articleTitle". Please wait.'); // Inform the user that the search is in progress

  // Call the API and await the result.
  var articleContent = await getWikipediaArticle(articleTitle);
  print(articleContent); // Print the full article response (raw JSON for now)
}
