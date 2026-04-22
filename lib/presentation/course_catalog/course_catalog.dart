import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/campus_selector_widget.dart';
import './widgets/course_card_widget.dart';
import './widgets/filter_chips_widget.dart';
import './widgets/filter_modal_widget.dart';
import './widgets/sort_bottom_sheet_widget.dart';

/// Course Catalog screen for browsing and enrolling in courses
/// Implements tab navigation, search, filtering, and infinite scroll
class CourseCatalog extends StatefulWidget {
  const CourseCatalog({super.key});

  @override
  State<CourseCatalog> createState() => _CourseCatalogState();
}

class _CourseCatalogState extends State<CourseCatalog>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _hasMoreCourses = true;
  String _selectedCampus = 'All Campuses';
  String _sortBy = 'Relevance';
  List<String> _activeFilters = [];
  List<Map<String, dynamic>> _courses = [];
  List<Map<String, dynamic>> _filteredCourses = [];
  int _currentPage = 1;
  final int _coursesPerPage = 10;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this, initialIndex: 0);
    _scrollController.addListener(_onScroll);
    _loadInitialCourses();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  /// Handle scroll for infinite loading
  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        !_isLoadingMore &&
        _hasMoreCourses) {
      _loadMoreCourses();
    }
  }

  /// Load initial courses
  Future<void> _loadInitialCourses() async {
    setState(() => _isLoading = true);

    await Future.delayed(const Duration(milliseconds: 800));

    setState(() {
      _courses = _getMockCourses();
      _filteredCourses = List.from(_courses);
      _isLoading = false;
    });
  }

  /// Load more courses for infinite scroll
  Future<void> _loadMoreCourses() async {
    if (_isLoadingMore || !_hasMoreCourses) return;

    setState(() => _isLoadingMore = true);

    await Future.delayed(const Duration(milliseconds: 600));

    setState(() {
      _currentPage++;
      final newCourses = _getMockCourses(page: _currentPage);
      if (newCourses.isEmpty) {
        _hasMoreCourses = false;
      } else {
        _courses.addAll(newCourses);
        _filteredCourses = List.from(_courses);
        _applyFilters();
      }
      _isLoadingMore = false;
    });
  }

  /// Pull to refresh
  Future<void> _onRefresh() async {
    _currentPage = 1;
    _hasMoreCourses = true;
    await _loadInitialCourses();
  }

  /// Apply search and filters
  void _applyFilters() {
    setState(() {
      _filteredCourses = _courses.where((course) {
        // Search filter
        if (_searchController.text.isNotEmpty) {
          final searchLower = _searchController.text.toLowerCase();
          final titleMatch = (course['title'] as String).toLowerCase().contains(
            searchLower,
          );
          final instructorMatch = (course['instructor'] as String)
              .toLowerCase()
              .contains(searchLower);
          if (!titleMatch && !instructorMatch) return false;
        }

        // Campus filter
        if (_selectedCampus != 'All Campuses' &&
            course['campus'] != _selectedCampus) {
          return false;
        }

        // Active filters
        for (final filter in _activeFilters) {
          if (filter.startsWith('Subject: ')) {
            final subject = filter.substring(9);
            if (course['subject'] != subject) return false;
          } else if (filter.startsWith('Level: ')) {
            final level = filter.substring(7);
            if (course['level'] != level) return false;
          } else if (filter.startsWith('Language: ')) {
            final language = filter.substring(10);
            if (course['language'] != language) return false;
          }
        }

        return true;
      }).toList();

      // Apply sorting
      _applySorting();
    });
  }

  /// Apply sorting
  void _applySorting() {
    switch (_sortBy) {
      case 'Rating':
        _filteredCourses.sort(
          (a, b) => (b['rating'] as double).compareTo(a['rating'] as double),
        );
        break;
      case 'Newest':
        _filteredCourses.sort(
          (a, b) => (b['id'] as int).compareTo(a['id'] as int),
        );
        break;
      case 'Price':
        _filteredCourses.sort(
          (a, b) => (a['price'] as double).compareTo(b['price'] as double),
        );
        break;
      default: // Relevance
        break;
    }
  }

  /// Remove active filter
  void _removeFilter(String filter) {
    setState(() {
      _activeFilters.remove(filter);
      _applyFilters();
    });
  }

  /// Show sort bottom sheet
  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => SortBottomSheetWidget(
        currentSort: _sortBy,
        onSortSelected: (sort) {
          setState(() {
            _sortBy = sort;
            _applySorting();
          });
          Navigator.pop(context);
        },
      ),
    );
  }

  /// Show filter modal
  void _showFilterModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterModalWidget(
        activeFilters: _activeFilters,
        onFiltersApplied: (filters) {
          setState(() {
            _activeFilters = filters;
            _applyFilters();
          });
        },
      ),
    );
  }

  /// Get mock courses data
  List<Map<String, dynamic>> _getMockCourses({int page = 1}) {
    if (page > 3) return []; // Simulate end of data

    final baseId = (page - 1) * _coursesPerPage;

    return List.generate(_coursesPerPage, (index) {
      final id = baseId + index + 1;
      final subjects = [
        'Computer Science',
        'Mathematics',
        'Physics',
        'Business',
        'Engineering',
      ];
      final levels = ['Beginner', 'Intermediate', 'Advanced'];
      final campuses = [
        'Stanford University',
        'MIT',
        'Harvard University',
        'UC Berkeley',
        'Yale University',
      ];
      final languages = ['English', 'Spanish', 'French', 'German'];

      return {
        'id': id,
        'title':
            'Course Title ${id}: ${subjects[id % subjects.length]} Fundamentals',
        'instructor':
            'Dr. ${['Sarah Johnson', 'Michael Chen', 'Emily Rodriguez', 'David Kim', 'Lisa Anderson'][id % 5]}',
        'instructorImage':
            'https://randomuser.me/api/portraits/${id % 2 == 0 ? 'women' : 'men'}/${(id % 50) + 1}.jpg',
        'instructorImageLabel':
            'Professional headshot of instructor with ${id % 2 == 0 ? 'long brown hair' : 'short dark hair'} wearing business attire',
        'rating': 4.0 + (id % 10) * 0.1,
        'reviewCount': 100 + (id * 50),
        'duration': '${4 + (id % 8)} weeks',
        'enrollmentCount': 500 + (id * 100),
        'thumbnail': 'https://picsum.photos/seed/${id}/400/300',
        'thumbnailLabel':
            'Course preview showing educational content with books and learning materials on a desk',
        'level': levels[id % levels.length],
        'price': id % 3 == 0 ? 0.0 : 49.99 + (id % 5) * 20.0,
        'campus': campuses[id % campuses.length],
        'subject': subjects[id % subjects.length],
        'language': languages[id % languages.length],
        'isEnrolled': id % 7 == 0,
        'isWishlisted': id % 5 == 0,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: CustomAppBar.standard(
        title: 'Course Catalog',
        actions: [
          IconButton(
            icon: CustomIconWidget(
              iconName: 'notifications_outlined',
              color: theme.colorScheme.onSurface,
              size: 24,
            ),
            onPressed: () {},
            tooltip: 'Notifications',
          ),
        ],
      ),
      body: Column(
        children: [
          // Tab Bar
          Container(
            color: theme.colorScheme.surface,
            child: TabBar(
              controller: _tabController,
              tabs: const [
                Tab(text: 'Catalog'),
                Tab(text: 'My Courses'),
                Tab(text: 'Wishlist'),
                Tab(text: 'Completed'),
              ],
            ),
          ),

          // Search Bar
          Container(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            color: theme.colorScheme.surface,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 6.h,
                    decoration: BoxDecoration(
                      color: theme.scaffoldBackgroundColor,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: theme.colorScheme.outline.withValues(alpha: 0.3),
                      ),
                    ),
                    child: TextField(
                      controller: _searchController,
                      style: theme.textTheme.bodyMedium,
                      decoration: InputDecoration(
                        hintText: 'Search courses, lectures...',
                        hintStyle: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.5,
                          ),
                        ),
                        prefixIcon: CustomIconWidget(
                          iconName: 'search',
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.7,
                          ),
                          size: 20,
                        ),
                        suffixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (_searchController.text.isNotEmpty)
                              IconButton(
                                icon: CustomIconWidget(
                                  iconName: 'clear',
                                  color: theme.colorScheme.onSurface.withValues(
                                    alpha: 0.7,
                                  ),
                                  size: 20,
                                ),
                                onPressed: () {
                                  _searchController.clear();
                                  _applyFilters();
                                },
                              ),
                            IconButton(
                              icon: CustomIconWidget(
                                iconName: 'mic',
                                color: theme.colorScheme.primary,
                                size: 20,
                              ),
                              onPressed: () {},
                              tooltip: 'Voice search',
                            ),
                          ],
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 3.w,
                          vertical: 1.5.h,
                        ),
                        isDense: true,
                      ),
                      onChanged: (value) {
                        setState(() {});
                        _applyFilters();
                      },
                      textInputAction: TextInputAction.search,
                    ),
                  ),
                ),
                SizedBox(width: 2.w),
                IconButton(
                  icon: CustomIconWidget(
                    iconName: 'filter_list',
                    color: _activeFilters.isNotEmpty
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurface,
                    size: 24,
                  ),
                  onPressed: _showFilterModal,
                  tooltip: 'Filter',
                ),
              ],
            ),
          ),

          // Campus Selector
          CampusSelectorWidget(
            selectedCampus: _selectedCampus,
            onCampusChanged: (campus) {
              setState(() {
                _selectedCampus = campus;
                _applyFilters();
              });
            },
          ),

          // Active Filters
          if (_activeFilters.isNotEmpty)
            FilterChipsWidget(
              filters: _activeFilters,
              onRemoveFilter: _removeFilter,
            ),

          // Course List
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Catalog Tab
                _buildCourseList(),
                // My Courses Tab
                _buildEmptyState(
                  'No enrolled courses yet',
                  'Browse catalog to enroll',
                ),
                // Wishlist Tab
                _buildEmptyState(
                  'Your wishlist is empty',
                  'Add courses to your wishlist',
                ),
                // Completed Tab
                _buildEmptyState(
                  'No completed courses',
                  'Complete courses to see them here',
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showSortBottomSheet,
        tooltip: 'Sort',
        child: CustomIconWidget(
          iconName: 'sort',
          color: theme.colorScheme.onPrimary,
          size: 24,
        ),
      ),
      bottomNavigationBar: const CustomBottomBar(
        currentItem: BottomBarItem.courses,
      ),
    );
  }

  /// Build course list with loading states
  Widget _buildCourseList() {
    final theme = Theme.of(context);

    if (_isLoading) {
      return ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
        itemCount: 5,
        itemBuilder: (context, index) => _buildSkeletonCard(theme),
      );
    }

    if (_filteredCourses.isEmpty) {
      return _buildEmptyState(
        'No courses found',
        'Try adjusting your filters or search',
      );
    }

    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: ListView.builder(
        controller: _scrollController,
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
        itemCount: _filteredCourses.length + (_isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == _filteredCourses.length) {
            return _buildSkeletonCard(theme);
          }

          final course = _filteredCourses[index];
          return CourseCardWidget(
            course: course,
            onTap: () {
              // Navigate to course detail
              Navigator.pushNamed(context, '/course-detail');
            },
            onLongPress: () {
              _showQuickActions(course);
            },
          );
        },
      ),
    );
  }

  /// Build skeleton loading card
  Widget _buildSkeletonCard(ThemeData theme) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 20.h,
            decoration: BoxDecoration(
              color: theme.colorScheme.outline.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          SizedBox(height: 2.h),
          Container(
            width: 60.w,
            height: 2.h,
            decoration: BoxDecoration(
              color: theme.colorScheme.outline.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          SizedBox(height: 1.h),
          Container(
            width: 40.w,
            height: 1.5.h,
            decoration: BoxDecoration(
              color: theme.colorScheme.outline.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }

  /// Build empty state
  Widget _buildEmptyState(String title, String subtitle) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.all(8.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: 'school',
              color: theme.colorScheme.outline,
              size: 80,
            ),
            SizedBox(height: 3.h),
            Text(
              title,
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 1.h),
            Text(
              subtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 4.h),
            ElevatedButton(
              onPressed: () {
                _tabController.animateTo(0);
              },
              child: const Text('Browse All Courses'),
            ),
          ],
        ),
      ),
    );
  }

  /// Show quick actions bottom sheet
  void _showQuickActions(Map<String, dynamic> course) {
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                margin: EdgeInsets.symmetric(vertical: 1.h),
                width: 10.w,
                height: 0.5.h,
                decoration: BoxDecoration(
                  color: theme.colorScheme.outline.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              ListTile(
                leading: CustomIconWidget(
                  iconName: course['isWishlisted'] == true
                      ? 'favorite'
                      : 'favorite_border',
                  color: theme.colorScheme.primary,
                  size: 24,
                ),
                title: Text(
                  course['isWishlisted'] == true
                      ? 'Remove from Wishlist'
                      : 'Add to Wishlist',
                  style: theme.textTheme.bodyLarge,
                ),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'share',
                  color: theme.colorScheme.primary,
                  size: 24,
                ),
                title: Text('Share Course', style: theme.textTheme.bodyLarge),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: CustomIconWidget(
                  iconName: 'explore',
                  color: theme.colorScheme.primary,
                  size: 24,
                ),
                title: Text(
                  'Similar Courses',
                  style: theme.textTheme.bodyLarge,
                ),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              SizedBox(height: 2.h),
            ],
          ),
        ),
      ),
    );
  }
}
