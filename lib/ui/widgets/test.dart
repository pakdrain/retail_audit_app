import 'package:flutter/material.dart';
import 'package:retail_audit_app/models/survey_models.dart';
class test extends StatefulWidget {
   test({super.key,this.avalablitylist});
  List<SurveyDetails> ? avalablitylist;
  @override
  State<test> createState() => _testState();
}

class _testState extends State<test> {
  @override
  Widget build(BuildContext context) {
    final list = widget.avalablitylist;
    return Scaffold(
      body: Center(child: Text("${list!.first.salesPerson}",style: TextStyle(fontSize: 50,),)),
    );
  }
}
