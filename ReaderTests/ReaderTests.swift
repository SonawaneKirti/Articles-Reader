//
//  ReaderTests.swift
//  ReaderTests
//
//  Created by Akash Auti on 16/09/25.
//

import XCTest
@testable import Reader

final class ReaderTests: XCTestCase {

    var sut: ArticleListViewController! // System under test
      var mockViewModel: MockNewsViewModel!

      override func setUp() {
          super.setUp()

          let storyboard = UIStoryboard(name: "Main", bundle: nil)
          sut = storyboard.instantiateViewController(withIdentifier: "ArticleListViewController") as? ArticleListViewController

          mockViewModel = MockNewsViewModel()
          sut.viewModel = mockViewModel

          // Force load the view hierarchy
          _ = sut.view
      }

      func test_fetchArticles_triggersViewModelAndReloadsTableView() {
          // Given
          let expectation = XCTestExpectation(description: "Table reloads after fetch")

          // Use method swizzling or closure override if needed
          sut.viewModel.fetchArticles {
              expectation.fulfill()
          }

          // When
          sut.viewModel.fetchArticles {
              self.sut.listTableview.reloadData()
          }

          // Then
          wait(for: [expectation], timeout: 1.0)
          XCTAssertTrue(mockViewModel.didFetch)
          XCTAssertEqual(sut.listTableview.numberOfRows(inSection: 0), 1)
      }

      override func tearDown() {
          sut = nil
          mockViewModel = nil
          super.tearDown()
      }
}
