import 'package:construction_admin/screens/Accounts/ui/pettycash_screen.dart';
import 'package:construction_admin/screens/home/ui/home_page.dart';
import 'package:construction_admin/screens/project/ui/project_page.dart';
import 'package:construction_admin/screens/quotation/ui/quotation_page.dart';
import 'package:construction_admin/widget/appbar_design.dart';
import 'package:flutter/material.dart';

class BottomNavigationBarPage extends StatefulWidget {
  final int initialIndex;
  const BottomNavigationBarPage({Key? key, this.initialIndex = 0,})
      : super(key: key);

  @override
  State<BottomNavigationBarPage> createState() =>
      _BottomNavigationBarPageState();
}

class _BottomNavigationBarPageState
    extends State<BottomNavigationBarPage> {
  int _selectedIndex = 0;
  final List<int> _pageStack = [0];
  String _projectCount = "";
  String _ongoing = "";
  String _completed = "";

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      debugPrint(' _selectedIndex : $_selectedIndex');
      if (!_pageStack.contains(index)) {
        _pageStack.add(index);
      }
    });
  }
  final List<String> _titles = ['Home', 'Projects','Petty Cash' ,'Quotation'];
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        key: _scaffoldKey,
        //drawer: const MainDrawer(),
        appBar: AppBarDesign(
          showDrawerIcon: _selectedIndex == 0 || _selectedIndex == 1 || _selectedIndex ==2 || _selectedIndex ==3,
          text:  _titles[_selectedIndex],
          onTap: () {
            _scaffoldKey.currentState?.openDrawer();
          },
        ),
        body: _getPage(_selectedIndex),
        bottomNavigationBar: SizedBox(
          height: 70,
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: const Color(0XFF16085c),
            unselectedItemColor: Colors.black,
            selectedFontSize: 15,
            unselectedFontSize: 15,
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            items: const [
              BottomNavigationBarItem(
                label: 'Home',
                icon: Icon(Icons.home),
              ),
              BottomNavigationBarItem(
                label: 'Projects',
                icon: Icon(Icons.business_sharp),
              ),
              BottomNavigationBarItem(
                label: 'Petty Cash',
                icon: Icon(Icons.credit_card),
              ),
              BottomNavigationBarItem(
                label: 'Quotation',
                icon: Icon(Icons.note_alt_sharp),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _getPage(int index) {
    switch (index) {
      case 0:
        return  HomePage(
          onProjectCountUpdate: (count,ongoing,completed) {
            setState(() {
              _projectCount = count;
              _ongoing=ongoing;
              _completed=completed;
            });
          },
        );
      case 1:
        return  ProjectPage(projectCount: _projectCount,ongoingProjectCount: _ongoing,completedProjectCount: _completed,);
      case 2:
        return const PettyCash();
        case 3:
        return const QuotationPage();
      default:
        return Container();
    }
  }
}
