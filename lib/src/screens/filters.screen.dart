import 'package:first_app/widgets/app.drawer.dart';
import 'package:flutter/material.dart';

class FiltersScreen extends StatefulWidget {
  static const routeName = "/filters-screen";
  final Map<String, bool> filter;
  final Function saveFilters;
  FiltersScreen(@required this.filter, @required this.saveFilters);

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  var _isInSommer = false;
  var _isInWinter = false;
  var _isForFamilies = false;
  @override
  initState() {
    _isInSommer = widget.filter['summer']!;
    _isInWinter = widget.filter['winter']!;
    _isForFamilies = widget.filter['family']!;
    super.initState();
  }

  Widget bulidSwitchListTile(
    String title,
    String subtitle,
    var currentValue,
    Function updateValue,
  ) {
    return SwitchListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      value: currentValue,
      onChanged: (val) => updateValue(val),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              final selectedFlters = {
                'summer': _isInSommer,
                'winter': _isInWinter,
                'family': _isForFamilies,
              };
              widget.saveFilters(selectedFlters);
            },
            icon: Icon(Icons.save),
          ),
        ],
        title: Center(
          child: Text(
            'شاشة الفلترة',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(height: 50),
          Expanded(
            child: ListView(
              children: [
                bulidSwitchListTile(
                  "الرحلات في الصيف",
                  "عرض الرحلات المتاحة في فصل الصيف",
                  _isInSommer,
                  (newValue) {
                    setState(() {
                      _isInSommer = newValue;
                    });
                  },
                ),
                bulidSwitchListTile(
                  "الرحلات في الشتاء",
                  "عرض الرحلات المتاحة في فصل الشتاء",
                  _isInWinter,
                  (newValue) {
                    setState(() {
                      _isInWinter = newValue;
                    });
                  },
                ),
                bulidSwitchListTile(
                  "الرحلات العائلية",
                  "عرض الرحلات المتاحة للعائلات",
                  _isForFamilies,
                  (newValue) {
                    setState(() {
                      _isForFamilies = newValue;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
