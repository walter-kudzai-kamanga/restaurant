import 'package:flutter/material.dart';

class Inventory extends StatefulWidget {
  const Inventory({super.key});

  @override
  State<Inventory> createState() => _InventoryState();
}

class _InventoryState extends State<Inventory> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f8fa),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// -------------------------------
              /// TOP NAV TABS
              /// -------------------------------
              _topTabs(),

              const SizedBox(height: 20),

              /// -------------------------------
              /// SUMMARY CARDS
              /// -------------------------------
              _summaryGrid(),

              const SizedBox(height: 20),

              /// -------------------------------
              /// FILTERS
              /// -------------------------------
              Text(
                "Filters",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              _filters(),

              const SizedBox(height: 20),

              /// -------------------------------
              /// SEARCH + ACTION BUTTONS
              /// -------------------------------
              _searchBar(),

              const SizedBox(height: 25),

              /// -------------------------------
              /// ITEM LIST
              /// -------------------------------
              _inventoryList(),
            ],
          ),
        ),
      ),

      /// -------------------------------
      /// ACTIVITY LOGS BUTTON
      /// -------------------------------
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: Colors.red,
        onPressed: () => _openActivityLogs(context),
        child: const Icon(Icons.notifications, color: Colors.white),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  Widget _topTabs() {
    final tabs = [
      {"name": "Stock Items", "active": true},
      {"name": "Purchases", "active": false},
      {"name": "Usage History", "active": false},
      {"name": "Reorder", "active": false, "badge": 3},
      {"name": "Cost Variance", "active": false},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var tab in tabs)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: _tabItem(
                tab["name"] as String,
                tab["active"] as bool,
                badge: tab["badge"] as int?,
              ),
            ),
        ],
      ),
    );
  }

  Widget _tabItem(String label, bool active, {int? badge}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: active ? Colors.blue.shade50 : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              color: active ? Colors.blue : Colors.black87,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (badge != null)
            Container(
              margin: const EdgeInsets.only(left: 6),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                badge.toString(),
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  Widget _summaryGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 1.8,
      children: const [
        _SummaryCard(title: "TOTAL ITEMS", value: "7"),
        _SummaryCard(title: "LOW STOCK", value: "3"),
        _SummaryCard(title: "OUT OF STOCK", value: "1"),
        _SummaryCard(title: "STOCK VALUE", value: "\$2065.04"),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  Widget _filters() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: const [
        _FilterChipWidget(label: "All Types"),
        _FilterChipWidget(label: "All Categories"),
        _FilterChipWidget(label: "All Status"),
        _FilterChipWidget(label: "Sort: Name"),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  Widget _searchBar() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: "Search items...",
              filled: true,
              fillColor: Colors.white,
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        _circleBtn(Icons.import_export),
        const SizedBox(width: 6),
        _circleBtn(Icons.cloud_download_outlined),
      ],
    );
  }

  Widget _circleBtn(IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: IconButton(onPressed: () {}, icon: Icon(icon, size: 22)),
    );
  }

  // ---------------------------------------------------------------------------
  Widget _inventoryList() {
    final items = [
      {
        "name": "beef (kg)",
        "category": "meats, ingredient",
        "store": "123",
        "kitchen": "100",
        "cost": "\$7.00",
        "total": "\$1561.00",
        "reorder": "2 months",
        "variance": "\$0.00",
      },
      {
        "name": "tomatoes (kg)",
        "category": "vegetables, ingredient",
        "store": "7.2",
        "kitchen": "61",
        "cost": "\$0.63",
        "total": "\$42.97",
        "reorder": "1 month",
        "variance": "\$0.00",
      },
    ];

    return Column(children: [for (var item in items) _itemCard(item)]);
  }

  Widget _itemCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item["name"],
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Text(
            item["category"],
            style: const TextStyle(color: Colors.black54, fontSize: 12),
          ),
          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _itemTile("Store", item["store"]),
              _itemTile("Kitchen", item["kitchen"]),
              _itemTile("Cost/Unit", item["cost"]),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _itemTile("Total Val", item["total"]),
              _itemTile("Reorder", item["reorder"]),
              _itemTile("Variance", item["variance"]),
            ],
          ),
        ],
      ),
    );
  }

  Widget _itemTile(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.black54),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  void _openActivityLogs(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.75,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Activity Logs",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView(
                  children: const [
                    _ActivityLogTile(
                      title: "Beef",
                      qty: "+90",
                      user: "Admin User",
                      date: "Dec 30 - 9:08 AM",
                    ),
                    _ActivityLogTile(
                      title: "Tomatoes",
                      qty: "+33.2",
                      user: "Admin User",
                      date: "Dec 28 - 2:18 PM",
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ============================================================================
// WIDGET CLASSES
// ============================================================================

class _SummaryCard extends StatelessWidget {
  final String title, value;
  const _SummaryCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _FilterChipWidget extends StatelessWidget {
  final String label;
  const _FilterChipWidget({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        color: Colors.white,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 4),
          const Icon(Icons.keyboard_arrow_down, size: 18),
        ],
      ),
    );
  }
}

class _ActivityLogTile extends StatelessWidget {
  final String title, qty, user, date;
  const _ActivityLogTile({
    required this.title,
    required this.qty,
    required this.user,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                qty,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text("By $user", style: const TextStyle(color: Colors.black54)),
          Text(date, style: const TextStyle(color: Colors.black45)),
        ],
      ),
    );
  }
}
