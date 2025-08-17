import 'package:flutter/material.dart';

// This widget provides a reusable pagination control UI component.
// It's stateless, as it only renders based on the properties passed to it.
class PaginationControls extends StatelessWidget {
  // The current active page number.
  final int currentPage;
  // The total number of available pages.
  final int totalPages;
  // A callback function to be executed when the user requests a page change.
  final ValueChanged<int> onPageChanged;

  const PaginationControls({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Previous page button.
        // It's disabled if the user is on the first page.
        IconButton(
          onPressed: currentPage > 1
              ? () {
                  onPageChanged(currentPage - 1);
                }
              : null,
          icon: const Icon(Icons.arrow_back_ios),
          color: Colors.blue,
        ),

        // A container to display the current page number and total pages.
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          margin: const EdgeInsets.symmetric(horizontal: 8.0),
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Text(
            '$currentPage of $totalPages',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        // Next page button.
        // It's disabled if the user is on the last page.
        IconButton(
          onPressed: currentPage < totalPages
              ? () {
                  onPageChanged(currentPage + 1);
                }
              : null,
          icon: const Icon(Icons.arrow_forward_ios),
          color: Colors.blue,
        ),
      ],
    );
  }
}
