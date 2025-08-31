import 'package:flutter/material.dart';

// void main() {
//   runApp(const OVOApp());
// }

// class OVOApp extends StatelessWidget {
//   const OVOApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'OVO Clone',
//       theme: ThemeData(
//         primarySwatch: Colors.purple,
//         visualDensity: VisualDensity.adaptivePlatformDensity,
//       ),
//       home: HomeScreen(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});


  static const Color _primaryColor = Color(0xFF6B42F2);
  static const Color _secondaryColor = Color(0xFF9C27B0);
  static const Color _whiteColor = Colors.white;
  static const Color _white70Color = Colors.white70;
  static const Color _yellowColor = Colors.yellow;
  static const Color _redColor = Colors.red;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildBalanceSection(),
              SizedBox(height: 20),
            _buildFavoritesSection(),
              SizedBox(height: 20),
            _buildPromotionsSection(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: _primaryColor,
      elevation: 0,
      title:  Text(
        'OVO',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 30,
          color: _whiteColor,
        ),
      ),
      actions: [
        IconButton(
          onPressed: () {},
          icon:  Icon(Icons.notifications, color: _whiteColor),
        ),
        IconButton(
          onPressed: () {},
          icon:  Icon(Icons.local_offer, color: _whiteColor),
        ),
      ],
    );
  }

  Widget _buildBalanceSection() {
    return Container(
      padding:  EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient:  LinearGradient(
          colors: [_primaryColor, _secondaryColor],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius:  BorderRadius.vertical(
          bottom: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 15,
            offset:  Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildBalanceCard(),
        ],
      ),
    );
  }
  
  Widget _buildBalanceCard() {
    return Container(
      padding:  EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          _buildBalanceHeader(),
             SizedBox(height: 12),
          _buildBalanceAmount(),
             SizedBox(height: 20),
          _buildActionButtons(),
             SizedBox(height: 16),
          _buildPayLaterButton(),
        ],
      ),
    );
  }
  
  Widget _buildBalanceHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'OVO Cash',
          style: TextStyle(
            color: _whiteColor,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        Row(
          children: [
             Icon(Icons.star, color: _yellowColor, size: 22),
             SizedBox(width: 6),
            Text(
              '2,438 Points',
              style: TextStyle(
                color: _whiteColor,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ],
    );
  }
  
  Widget _buildBalanceAmount() {
    return Row(
      children: [
        Text(
          'Total saldo',
          style: TextStyle(
            color: _white70Color,
            fontSize: 16,
          ),
        ),
         SizedBox(width: 8),
         Text(
          'Rp 19,075',
          style: TextStyle(
            color: _whiteColor,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ],
    );
  }
  
  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildActionButton(Icons.add_circle_outline, 'Top Up'),
        _buildActionButton(Icons.sync_alt, 'Transfer'),
        _buildActionButton(Icons.credit_card, 'Tarik Tunai'),
        _buildActionButton(Icons.history, 'History'),
      ],
    );
  }
  
  Widget _buildActionButton(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding:  EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: _whiteColor, size: 28),
        ),
         SizedBox(height: 6),
        Text(
          label,
          style:  TextStyle(
            color: _whiteColor,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildPayLaterButton() {
    return Container(
      width: double.infinity,
      padding:  EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child:  Center(
        child: Text(
          'Pay Later',
          style: TextStyle(
            color: _whiteColor,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildFavoritesSection() {
    return Container(
      padding:  EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           Text(
            'Favorit',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
           SizedBox(height: 16),
          _buildServicesGrid(),
        ],
      ),
    );
  }
 
  Widget _buildServicesGrid() {
    return GridView.count(
      crossAxisCount: 4,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      children: [
        _buildServiceItem(Icons.savings, 'Nabung by Superbank', Colors.purple, isNew: true),
        _buildServiceItem(Icons.account_balance, 'Pinjaman', Colors.blue, isNew: true),
        _buildServiceItem(Icons.credit_card, 'Uang Elektronik', Colors.orange),
        _buildServiceItem(Icons.attach_money, 'Angsuran Kredit', Colors.teal),
        _buildServiceItem(Icons.phone_android, 'Pulsa/Paket Data', Colors.blue),
        _buildServiceItem(Icons.flash_on, 'PLN', Colors.amber),
        _buildServiceItem(Icons.water, 'Air PDAM', Colors.lightBlue),
        _buildServiceItem(Icons.health_and_safety, 'BPJS Kesehatan', Colors.green),
      ],
    );
  }
  
  Widget _buildServiceItem(IconData icon, String label, Color color, {bool isNew = false}) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              padding:  EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: color, size: 30),
            ),
            if (isNew)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding:  EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: _redColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child:  Text(
                    'baru',
                    style: TextStyle(
                      color: _whiteColor,
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
         SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style:  TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
 
  Widget _buildPromotionsSection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20),
      padding:  EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.purple[100],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         Text(
            'Mau bunga 5%? Yuk, upgrade ke OVO Nabung!',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Mudah, cepet, dan cuan!',
            style: TextStyle(
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: _primaryColor,
                foregroundColor: _whiteColor,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child:  Text(
                'Cek OVO Nabung',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: _primaryColor,
      unselectedItemColor: Colors.grey,
      currentIndex: 0,
      items:  [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.account_balance_wallet),
          label: 'Finance',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.payments),
          label: 'Pay',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.inbox),
          label: 'Inbox',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}