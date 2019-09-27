import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'package:alert_app/models/User.dart';
import 'package:intl/intl.dart';

class TermsNConditions extends StatefulWidget {
  @override
  _TermsNConditionsState createState() => _TermsNConditionsState();
}

class _TermsNConditionsState extends State<TermsNConditions > {

  bool _value1 = true;

  User user;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    this.user = authBloc.user;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            child: Column(
              children: <Widget>[
                Container(
                  height: 100.0,
                  color: Colors.red,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: <Widget>[
                      GestureDetector(
                        onTap: (){
                          Navigator.pop(context);
                        },
                        child: Container(
                            width: 75.0,
                            color: Color(0xff55B2BF),
                            child: Center(
                              child: SvgPicture.asset("assets/back_icon.svg"),
                            )
                        ),
                      ),
                      Expanded(
                          child: Container(
                            padding: EdgeInsets.all(10.0),
                            child: Text("Terms and Conditions", style: TextStyle(fontSize: 22.0, color: Colors.white, fontWeight: FontWeight.bold),),
                          )
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Terms and Conditions (\"Terms\")", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("==============", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 5.0),),

                      Text("Last updated: July 19, 2019\n\nPlease read these Terms and Conditions (\"Terms\", \"Terms and Conditions\") carefully before using the http://seatbeltmedic.com website (the \"Service\") operated by Prevention Seatbelt Medic (\"us\", \"we\", or \"our\").\n\nYour access to and use of the Service is conditioned on your acceptance of and compliance with these Terms. These Terms apply to all visitors, users and others who access or use the App or Service.\n\nBy accessing or using the Service you agree to be bound by these Terms. If you disagree with any part of the terms then you may not access the Service.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Accounts", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("---------", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("When you create an account with us, you must provide us information that is accurate, complete, and current at all times. Failure to do so constitutes a breach of the Terms, which may result in immediate termination of your account on our Service.\n\nYou are responsible for safeguarding the password that you use to access the Service and for any activities or actions under your password, whether your password is with our Service or a third-party service.\n\nYou agree not to disclose your password to any third party. You must notify us immediately upon becoming aware of any breach of security or unauthorized use of your account.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Links To Other Web Sites", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("--------------", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("Our Service may contain links to third-party web sites or services that are not owned or controlled by Prevention Seatbelt Medic.\n\nPrevention Seatbelt Medic has no control over, and assumes no responsibility for, the content, privacy policies, or practices of any third party web sites or services. You further acknowledge and agree that Prevention Seatbelt Medic shall not be responsible or liable, directly or indirectly, for any damage or loss caused or alleged to be caused by or in connection with use of or reliance on any such content, goods or services available on or through any such web sites or services.\n\nWe strongly advise you to read the terms and conditions and privacy policies of any third-party web sites or services that you visit.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Termination", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("----------", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("We may terminate or suspend access to our Service immediately, without prior notice or liability, for any reason whatsoever, including without limitation if you breach the Terms.\n\nAll provisions of the Terms which by their nature should survive termination shall survive termination, including, without limitation, ownership provisions, warranty disclaimers, indemnity and limitations of liability.\n\nWe may terminate or suspend your account immediately, without prior notice or liability, for any reason whatsoever, including without limitation if you breach the Terms.\n\nUpon termination, your right to use the Service will immediately cease. If you wish to terminate your account, you may simply discontinue using the Service.\n\nAll provisions of the Terms which by their nature should survive termination shall survive termination, including, without limitation, ownership provisions, warranty disclaimers, indemnity and limitations of liability.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),



                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Governing Law", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("----------", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Text("These Terms shall be governed and construed in accordance with the laws of South Africa, without regard to its conflict of law provisions.\n\nOur failure to enforce any right or provision of these Terms will not be considered a waiver of those rights. If any provision of these Terms is held to be invalid or unenforceable by a court, the remaining provisions of these Terms will remain in effect. These Terms constitute the entire agreement between us regarding our Service, and supersede and replace any prior agreements we might have between us regarding the Service.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),



                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Changes", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("--------", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Text("We reserve the right, at our sole discretion, to modify or replace these Terms at any time. If a revision is material we will try to provide at least 30 days notice prior to any new terms taking effect. What constitutes a material change will be determined at our sole discretion.\n\nBy continuing to access or use our Service after those revisions become effective, you agree to be bound by the revised terms. If you do not agree to the new terms, please stop using the Service.\n\n", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Contact Us: info@seatbeltmedic.com", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("--------", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Text("If you have any questions about these Terms, please contact us.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),



                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("EULA", style: TextStyle(fontSize: 22.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("End-User License Agreement (\"Agreement\")", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("===============", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("Last updated: July 19, 2019\n\nPlease read this End-User License Agreement (\"Agreement\") carefully before clicking the \"I Agree\" button, downloading or using Prevention Seatbelt Medic (\"Application\")\n\nBy clicking the \"I Agree\" button, downloading or using the Application, you are agreeing to be bound by the terms and conditions of this Agreement.\n\nThis Agreement is a legal agreement between you (either an individual or a single entity) and Prevention Seatbelt Medic and it governs your use of the Application made available to you by Prevention Seatbelt Medic.\n\nIf you do not agree to the terms of this Agreement, do not click on the \"I Agree\" button and do not download or use the Application.\n\nThe Application is licensed, not sold, to you by Prevention Seatbelt Medic for use strictly in accordance with the terms of this Agreement.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("License", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("------", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("Prevention Seatbelt Medic grants you a revocable, non-exclusive, non-transferable, limited license to download, install and use the Application solely for your personal, non-commercial purposes strictly in accordance with the terms of this Agreement.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),



                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Third-Party Services", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("------", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),



                      Text("The Application may display, include or make available third-party content (including data, information, applications and other products services) or provide links to third-party websites or services (\"Third-Party Services\").\n\nYou acknowledge and agree that Prevention Seatbelt Medic shall not be responsible for any Third-Party Services, including their accuracy, completeness, timeliness, validity, copyright compliance, legality, decency, quality or any other aspect thereof. Prevention Seatbelt Medic does not assume and shall not have any liability or responsibility to you or any other person or entity for any Third-Party Services.\n\nThird-Party Services and links thereto are provided solely as a convenience to you and you access and use them entirely at your own risk and subject to such third parties' terms and conditions.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),



                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Term and Termination", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("------------", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Text("This Agreement shall remain in effect until terminated by you or Prevention SeatbeltMedic.\n\nPrevention Seatbelt Medic may, in its sole discretion, at any time and for any or no reason, suspend or terminate this Agreement with or without prior notice.\n\nThis Agreement will terminate immediately, without prior notice from Prevention Seatbelt Medic, in the event that you fail to comply with any provision of this Agreement. You may also terminate this Agreement by deleting the Application and all copies thereof from your mobile device or from your computer.\n\nUpon termination of this Agreement, you shall cease all use of the Application and delete all copies of the Application from your mobile device or from your computer.\n\nTermination of this Agreement will not limit any of Prevention Seatbelt Medic's rights or remedies at law or in equity in case of breach by you (during the term of this Agreement) of any of your obligations under the present Agreement. ", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Amendments to this Agreement", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("------------", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Text("Prevention Seatbelt Medic reserves the right, at its sole discretion, to modify or replace this Agreement at any time. If a revision is material we will provide at least 30 days' notice prior to any new terms taking effect. What constitutes a material change will be determined at our sole discretion.\n\nBy continuing to access or use our Application after any revisions become effective, you agree to be bound by the revised terms. If you do not agree to the new terms, you are no longer authorized to use the Application.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Governing Law", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("----------", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Text("The laws of South Africa, excluding its conflicts of law rules, shall govern this Agreement and your use of the Application. Your use of the Application may also be subject to other local, state, national, or international laws.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Contact Information ", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("----------\n\nIf you have any questions about this Agreement, please contact us.", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),



                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Entire Agreement", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("----------\n\nThe Agreement constitutes the entire agreement between you and Prevention Seatbelt Medic regarding your use of the Application and supersedes all prior and contemporaneous written or oral agreements between you and Prevention Seatbelt Medic.\n\nYou may be subject to additional terms and conditions that apply when you use or purchase other Prevention Seatbelt Medic's services, which Prevention Seatbelt Medic will provide to you at the time of such use or purchase.", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),



                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Terms of Service", style: TextStyle(fontSize: 22.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("Terms of Service (\"Terms\")", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("===============\n\nLast updated: July 19, 2019\n\nPlease read these Terms of Service (\"Terms\", \"Terms of Service\") carefully before using the https://seatbeltmedic.com website or the Application, (the \"Service\") developed by Prevention Seatbelt Medic (\"us\", \"we\", or \"our\").\n\nYour access to and use of the Service is conditioned on your acceptance of and compliance with these Terms. These Terms apply to all visitors, users and others who access or use the Service.\n\nBy accessing or using the Service you agree to be bound by these Terms. If you disagree with any part of the terms then you may not access the Service.", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Accounts", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("When you create an account with us, you must provide us information that is accurate, complete, and current at all times. Failure to do so constitutes a breach of the Terms, which may result in immediate termination of your account on our Service.\n\nYou are responsible for safeguarding the password that you use to access the Service and for any activities or actions under your password, whether your password is with our Service or a third-party service.\n\nYou agree not to disclose your password to any third party. You must notify us immediately upon becoming aware of any breach of security or unauthorized use of your account.", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Links To Other Web Sites", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("------------------\n\nOur Service may contain links to third-party web sites or services that are not owned or controlled by Prevention Seatbelt Medic.\n\nPrevention Seatbelt Medic has no control over, and assumes no responsibility for, the content, privacy policies, or practices of any third party web sites or services. You further acknowledge and agree that Prevention Seatbelt Medic shall not be responsible or liable, directly or indirectly, for any damage or loss caused or alleged to be caused by or in connection with use of or reliance on any such content, goods or services available on or through any such web sites or services.\n\nWe strongly advise you to read the terms and conditions and privacy policies of any third-party web sites or services that you visit.", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Termination", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("------------\n\nWe may terminate or suspend access to our Service immediately, without prior notice or liability, for any reason whatsoever, including without limitation if you breach the Terms.\n\n All provisions of the Terms which by their nature should survive termination shall survive termination, including, without limitation, ownership provisions, warranty disclaimers, indemnity and limitations of liability.\n\nWe may terminate or suspend your account immediately, without prior notice or liability, for any reason whatsoever, including without limitation if you breach the Terms.\n\nUpon termination, your right to use the Service will immediately cease. If you wish to terminate your account, you may simply discontinue using the Service.\n\nAll provisions of the Terms which by their nature should survive termination shall survive termination, including, without limitation, ownership provisions, warranty disclaimers, indemnity and limitations of liability.", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Governing Law", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("------------\n\nThese Terms shall be governed and construed in accordance with the laws of South Africa, without regard to its conflict of law provisions.\n\nOur failure to enforce any right or provision of these Terms will not be considered a waiver of those rights. If any provision of these Terms is held to be invalid or unenforceable by a court, the remaining provisions of these Terms will remain in effect. These Terms constitute the entire agreement between us regarding our Service, and supersede and replace any prior agreements we might have between us regarding the Service.", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),



                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Changes", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("--------\n\nWe reserve the right, at our sole discretion, to modify or replace these Terms at any time. If a revision is material we will try to provide at least 30 days notice prior to any new terms taking effect. What constitutes a material change will be determined at our sole discretion.\n\nBy continuing to access or use our Service after those revisions become effective, you agree to be bound by the revised terms. If you do not agree to the new terms, please stop using the Service. ", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Contact Us", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("--------\n\nIf you have any questions about these Terms, please contact us.", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Terms of Use", style: TextStyle(fontSize: 22.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("Terms of Use (\"Terms\")  ", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("====================", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("Last updated: July 19, 2019\n\nPlease read these Terms of Use (\"Terms\", \"Terms of Use\") carefully before using the https://seatbeltmedic.com website or the Application (the \"Service\") developed by Prevention Seatbelt Medic (\"us\", \"we\", or \"our\").\n\nYour access to and use of the Service is conditioned on your acceptance of and compliance with these Terms. These Terms apply to all visitors, users and others who access or use the Service.\n\nBy accessing or using the Service you agree to be bound by these Terms. If you disagree with any part of the terms then you may not access the Service.", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),



                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Accounts", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("--------\n\nWhen you create an account with us, you must provide us information that is accurate, complete, and current at all times. Failure to do so constitutes a breach of the Terms, which may result in immediate termination of your account on our Service.\n\nYou are responsible for safeguarding the password that you use to access the Service and for any activities or actions under your password, whether your password is with our Service or a third-party service.\n\nYou agree not to disclose your password to any third party. You must notify us immediately upon becoming aware of any breach of security or unauthorized use of your account.", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),



                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Links To Other Web Sites ", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("-------------\n\nOur Service may contain links to third-party web sites or services that are not owned or controlled by Prevention Seatbelt Medic.\n\nPrevention Seatbelt Medic has no control over, and assumes no responsibility for, the content, privacy policies, or practices of any third party web sites or services. You further acknowledge and agree that Prevention Seatbelt Medic shall not be responsible or liable, directly or indirectly, for any damage or loss caused or alleged to be caused by or in connection with use of or reliance on any such content, goods or services available on or through any such web sites or services.\n\nWe strongly advise you to read the terms and conditions and privacy policiesof any third-party web sites or services that you visit.", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Termination", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("--------\n\nWe may terminate or suspend access to our Service immediately, without prior notice or liability, for any reason whatsoever, including without limitation if you breach the Terms.\n\nUpon termination, your right to use the Service will immediately cease. If youwish to terminate your account, you may simply discontinue using the Service.\n\nAll provisions of the Terms which by their nature should survive termination shall survive termination, including, without limitation, ownership provisions, warranty disclaimers, indemnity and limitations of liability.", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),



                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Governing Law ", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("--------\n\nThese Terms shall be governed and construed in accordance with the laws of South Africa, without regard to its conflict of law provisions.\n\nOur failure to enforce any right or provision of these Terms will not be considered a waiver of those rights. If any provision of these Terms is held to be invalid or unenforceable by a court, the remaining provisions of these Terms will remain in effect. These Terms constitute the entire agreement between us regarding our Service, and supersede and replace any prior agreements we might have between us regarding the Service.", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),



                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Changes", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("--------\n\nWe reserve the right, at our sole discretion, to modify or replace these Terms at any time. If a revision is material we will try to provide at least 30 days notice prior to any new terms taking effect. What constitutes a material change will be determined at our sole discretion.\n\nBy continuing to access or use our Service after those revisions become effective, you agree to be bound by the revised terms. If you do not agree to the new terms, please stop using the Service.", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Contact Us", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("--------\n\nIf you have any questions about these Terms, please contact us.",style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Container(
                        child: Row(
                          children: <Widget>[
                            Text("Agreed", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),
                            Checkbox(
                                activeColor: Color(0xffd30000),
                              value: true,
                              onChanged: (value){

                              },
                            )
                          ],
                        ),
                      ),
                      Text(DateFormat.yMMMd().format(user.termsAccepted), style: TextStyle(fontSize: 12.0, color: Color(0x40000000)),)
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

