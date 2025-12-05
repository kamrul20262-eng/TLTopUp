import 'package:flutter/material.dart';

void main() => runApp(TLTopUpApp());

class TLTopUpApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TL TopUp',
      theme: ThemeData(
        primaryColor: Color(0xFF0FA58E),
        scaffoldBackgroundColor: Colors.grey[100],
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF0FA58E),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final List<Map<String,String>> games = [
    {'title':'Free Fire','img':'assets/logo.png'},
    {'title':'FF Unipin','img':'assets/logo.png'},
    {'title':'Evo Access','img':'assets/logo.png'},
    {'title':'Level Up Pass','img':'assets/logo.png'},
  ];

  final List<Map<String,String>> packages = [
    {'label':'25 Diamond','price':'৳24'},
    {'label':'50 Diamond','price':'৳38'},
    {'label':'115 Diamond','price':'৳80'},
    {'label':'240 Diamond','price':'৳160'},
    {'label':'610 Diamond','price':'৳405'},
    {'label':'1240 Diamond','price':'৳800'},
    {'label':'2530 Diamond','price':'৳1620'},
    {'label':'Weekly','price':'৳156'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('TL TopUp'),
        actions: [
          IconButton(icon: Icon(Icons.history), onPressed: (){}),
          Padding(
            padding: const EdgeInsets.only(right:8.0),
            child: CircleAvatar(backgroundImage: AssetImage('assets/logo.png')),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('New Game Top-Up', style: TextStyle(fontSize:20, fontWeight: FontWeight.bold)),
            SizedBox(height:12),
            SizedBox(
              height:120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: games.length,
                itemBuilder: (c,i){
                  return Container(
                    width:140,
                    margin: EdgeInsets.only(right:12),
                    child: Card(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(games[i]['img']!, width:64, height:64),
                          SizedBox(height:8),
                          Text(games[i]['title']!, textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.w600))
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height:18),
            Text('Select Recharge', style: TextStyle(fontSize:18, fontWeight: FontWeight.w600)),
            SizedBox(height:10),
            GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: packages.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, childAspectRatio: 3.2, crossAxisSpacing: 10, mainAxisSpacing: 10
              ),
              itemBuilder: (c,i){
                return ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    primary: Colors.white,
                    onPrimary: Colors.black87,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    elevation: 1
                  ),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(
                      builder: (_) => ConfirmScreen(package: packages[i])
                    ));
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:[
                      Text(packages[i]['label']!, style: TextStyle(fontWeight: FontWeight.w600)),
                      Text(packages[i]['price']!, style: TextStyle(color: Color(0xFF0FA58E), fontWeight: FontWeight.w600)),
                    ]
                  ),
                );
              }
            ),
            SizedBox(height:18),
            Center(child: Text('Support: 01613956719', style: TextStyle(color: Colors.black54))),
          ],
        ),
      ),
    );
  }
}

class ConfirmScreen extends StatefulWidget {
  final Map<String,String> package;
  ConfirmScreen({required this.package});
  @override
  _ConfirmScreenState createState() => _ConfirmScreenState();
}

class _ConfirmScreenState extends State<ConfirmScreen> {
  final _playerController = TextEditingController();
  String _selectedPayment = 'Bkash';
  @override
  void dispose() {
    _playerController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Confirm Recharge'),
      ),
      body: Padding(
        padding: EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Package: ${widget.package['label']}', style: TextStyle(fontSize:16, fontWeight: FontWeight.w600)),
            SizedBox(height:10),
            TextField(
              controller: _playerController,
              decoration: InputDecoration(
                labelText: 'Enter Player ID',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height:12),
            Text('Select Payment', style: TextStyle(fontWeight: FontWeight.w600)),
            SizedBox(height:8),
            DropdownButtonFormField<String>(
              value: _selectedPayment,
              items: ['Bkash','Nagad','Rocket','Manual'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              onChanged: (v){ setState(()=> _selectedPayment = v!); },
            ),
            SizedBox(height:12),
            if(_selectedPayment=='Bkash' || _selectedPayment=='Nagad')
              Card(
                color: Colors.white,
                child: Padding(
                  padding: EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Payment Number', style: TextStyle(fontWeight: FontWeight.w600)),
                      SizedBox(height:6),
                      Text('01613956719', style: TextStyle(fontSize:16)),
                      SizedBox(height:6),
                      Text('Please send the payment to above number and enter the transaction ID in next step.', style: TextStyle(color: Colors.black54)),
                    ],
                  ),
                ),
              ),
            Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Dummy success flow
                  if(_playerController.text.trim().isEmpty){
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Please enter Player ID')));
                    return;
                  }
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => SuccessScreen(package: widget.package, playerId: _playerController.text)));
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical:14.0),
                  child: Text('Pay ${widget.package['price']}', style: TextStyle(fontSize:16)),
                )
              ),
            )
          ],
        ),
      ),
    );
  }
}

class SuccessScreen extends StatelessWidget {
  final Map<String,String> package;
  final String playerId;
  SuccessScreen({required this.package, required this.playerId});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Success'),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, size:88, color: Colors.green),
              SizedBox(height:12),
              Text('Recharge Requested', style: TextStyle(fontSize:20, fontWeight: FontWeight.w600)),
              SizedBox(height:8),
              Text('Package: ${package['label']}\nPlayer ID: $playerId', textAlign: TextAlign.center),
              SizedBox(height:18),
              ElevatedButton(
                onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                child: Text('Back to Home')
              )
            ],
          ),
        ),
      ),
    );
  }
}
