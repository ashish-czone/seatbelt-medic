import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:alert_app/bloc/AuthBloc.dart';
import 'package:alert_app/models/User.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/gestures.dart';
import 'package:intl/intl.dart';


class PrivacyPolicy extends StatefulWidget {
  @override
  _PrivacyPolicyState createState() => _PrivacyPolicyState();
}

class _PrivacyPolicyState extends State<PrivacyPolicy > {

  final f = new DateFormat('dd-MM-yyyy');
  bool _value1 = true;

  User user;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    this.user = authBloc.user;
  }


  launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      Fluttertoast.showToast(msg: 'Could not launch $url');
    }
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
                            child: Text("PRIVACY POLICY", style: TextStyle(fontSize: 22.0, color: Colors.white, fontWeight: FontWeight.bold),),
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
                          Text("Privacy Policy", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                          Text("==============", style: TextStyle(fontSize: 20.0, color: Color(0xffd30000), fontWeight: FontWeight.bold),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 5.0),),
                      Text("Effective date: July 19, 2019"
                     , style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                      Text("Prevention Seatbelt Medic (\"us\", \"we\", or \"our\") operates the Prevention Seatbelt Medic mobile application (hereinafter referred to as the \"Service\" ).\n\n This page informs you of our policies regarding the collection, use, and disclosure of personal data when you use our Service and the choices you have associated with that data.\n\nWe use your data to provide and improve the Service. By using the Service, you agree to the collection and use of information in accordance with this policy. Unless otherwise defined in this Privacy Policy, the terms used in this Privacy Policy have the same meanings as in our Terms and Conditions.",
                        style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)), ),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                     Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: <Widget>[
                         Text("Definitions"
                           ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                         Text("----------"
                           ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                       ],
                     ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("* Service\n\nService is the Prevention Seatbelt Medic mobile application developed by Prevention Seatbelt Medic"
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Text("* Personal Data\n\nPersonal Data means data about a living individual who can be identified from those data (or from those and other information either in our possession or likely to come into our possession)."
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text(" Usage Data\n\nUsage Data is data collected automatically either generated by the use of the Service or from the Service infrastructure itself (for example, the duration of a page visit)."
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Text(" * Cookies\n\n Cookies are small files stored on your device (computer or mobile device)."
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Information Collection and Use"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                          Text("-------------------------------"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),

                        ],
                      ),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("We collect several different types of information for various purposes to provide and improve our Service to you."
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Types of Data Collected"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),

                          Text("~~~~~~~~~~~~~~~~~~~~~"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                        ],
                      ),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Personal Data"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                          Text("****************"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                        ],
                      ),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Text("While using our Service, we may ask you to provide us with certain personally identifiable information that can be used to contact or identify you (\"Personal Data\"). Personally identifiable information may include, but is not limited to:"
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text(" * Email address\n* First name and last name\n* Phone number\n* Address, State, Province, ZIP/Postal code, City\n* Cookies and Usage Data"
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                     Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: <Widget>[
                         Text("Usage Data "
                           ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                         Text("*********** "
                           ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                       ],
                     ),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("When you access the Service by or through a mobile device, we may collect certain information automatically, including, but not limited to, the type of mobile device you use, your mobile device unique ID, the IP address of your mobile device, your mobile operating system, the type of mobile Internet browser you use, unique device identifiers and other diagnostic data (\"Usage Data\")."
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Tracking &amp; Cookies Data "
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                          Text("************* "
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("We use cookies and similar tracking technologies to track the activity on our Service and we hold certain information.\n\nCookies are files with a small amount of data which may include an anonymous unique identifier. Cookies are sent to your browser from a website and stored on your device. Other tracking technologies are also used such as beacons, tags and scripts to collect and track information and to improve and analyse our Service.\n\nYou can instruct your browser to refuse all cookies or to indicate when a cookie is being sent. However, if you do not accept cookies, you may not be able to use some portions of our Service."
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("Examples of Cookies we use:\n\n* Session Cookies. We use Session Cookies to operate our Service.\n* Preference Cookies. We use Preference Cookies to remember your preferencesand various settings.\n* Security Cookies. We use Security Cookies for security purposes."
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Use of Data"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                          Text("--------- "
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                        ],
                      ),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("Prevention Seatbelt Medic uses the collected data for various purposes:\n\n * To provide and maintain the Service\n* To notify you about changes to our Service\n * To allow you to participate in interactive features of our Service when you choose to do so\n  * To provide customer care and support\n* To provide analysis or valuable information so that we can improve the Service\n * To monitor the usage of the Service\n  * To detect, prevent and address technical issues"
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Transfer Of Data"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                          Text("----------- "
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                        ],
                      ),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("Your information, including Personal Data, may be transferred to - and maintained on - computers located outside of your state, province, country or other governmental jurisdiction where the data protection laws may differ than those from your jurisdiction.\n\nIf you are located outside South Africa and choose to provide information to us, please note that we transfer the data, including Personal Data, to South Africa and process it there.\n\nYour consent to this Privacy Policy followed by your submission of such information represents your agreement to that transfer.\n\nPrevention Seatbelt Medic will take all steps reasonably necessary to ensure that your data is treated securely and in accordance with this Privacy Policy and no transfer of your Personal Data will take place to an organization or a country unless there are adequate controls in place including the security of your data and other personal information."
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Disclosure Of Data  "
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                          Text("------------- "
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                        ],
                      ),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Legal Requirements"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                          Text("~~~~~~~~~~~~~~~"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                        ],
                      ),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("Prevention Seatbelt Medic may disclose your Personal Data in the good faith belief that such action is necessary to:\n\n  * To comply with a legal obligation\n\n * To protect and defend the rights or property of Prevention Seatbelt Medic\n\n * To prevent or investigate possible wrongdoing in connection with the Service\n\n * To protect the personal safety of users of the Service or the public\n\n* To protect against legal liability."
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      RichText(
                        text: TextSpan(
                          children: <TextSpan>[
                            TextSpan(text: 'As an European citizen, under GDPR, you have certain individual rights. You can learn more about these guides in the',style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                            TextSpan(text: ' GDPR Guide' ,
                              style: TextStyle(decoration: TextDecoration.underline,fontSize: 14.0, color: Color(0xb3000000)),
                              recognizer:TapGestureRecognizer()..onTap = (){launchURL('https://termsfeed.com/blog/gdpr/#Individual_Rights_Under_the_GDPR');},
                            ),
                          ],
                        ),
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Security of Data"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                          Text("-------------"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                        ],
                      ),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Text("The security of your data is important to us but remember that no method of transmission over the Internet or method of electronic storage is 100% secure. While we strive to use commercially acceptable means to protect your Personal Data, we cannot guarantee its absolute security."
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Service Providers"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                          Text("-------------"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                        ],
                      ),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("We may employ third party companies and individuals to facilitate our Service (\"Service Providers\"), to provide the Service on our behalf, to perform Service-related services or to assist us in analyzing how our Service is used.\n\nThese third parties have access to your Personal Data only to perform these tasks on our behalf and are obligated not to disclose or use it for any other purpose."
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Analytics"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                          Text("~~~~~~~~~~"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                        ],
                      ),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("We may use third-party Service Providers to monitor and analyze the use of our Service.\n\n * Clicky"
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      RichText(
                        text: TextSpan(
                          children: <TextSpan>[
                            TextSpan(text: 'Clicky is a web analytics service. Read the Privacy Policy for Clicky',style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                            TextSpan(text: ' here:' ,
                                style: TextStyle(decoration: TextDecoration.underline,fontSize: 14.0, color: Color(0xb3000000)),
                                recognizer:TapGestureRecognizer()..onTap = (){launchURL('https://clicky.com/terms/');},
                                ),
                          ],
                        ),
                      ),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Links to Other Sites"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                          Text("--------------"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                        ],
                      ),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("Our Service may contain links to other sites that are not operated by us. If you click a third party link, you will be directed to that third party's site. We strongly advise you to review the Privacy Policy of every site you visit.\n\nWe have no control over and assume no responsibility for the content, privacy policies or practices of any third party sites or services."
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),



                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Children's Privacy "
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                          Text("-------------"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                        ],
                      ),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("Our Service does not address anyone under the age of 18 (\"Children\").\n\nWe do not knowingly collect personally identifiable information from anyone under the age of 18. If you are a parent or guardian and you are aware that your Child has provided us with Personal Data, please contact us. If we become aware that we have collected Personal Data from children without verification of parental consent, we take steps to remove that information from our servers."
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Changes to This Privacy Policy"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                          Text("-------------"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Text("We may update our Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy on this page.\n\nWe will let you know via email and/or a prominent notice on our Service, prior to the change becoming effective and update the \"effective date\" at the top of this Privacy Policy.\n\nYou are advised to review this Privacy Policy periodically for any changes. Changes to this Privacy Policy are effective when they are posted on this page."
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Contact Us"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                          Text("----------"
                            ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                        ],
                      ),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("If you have any questions about this Privacy Policy, please contact us:\n\n  * By email: info@seatbeltmedic.com"
                        ,style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),



                      Container(
                        child: Row(
                          children: <Widget>[
                            Text("Agreed",
                              style: TextStyle(
                                  fontSize: 20.0,
                                  color: Color(0xffd30000),
                                  fontWeight: FontWeight.bold),),
                            Checkbox(
                                activeColor: Color(0xffd30000),
                                value: true,
                                onChanged: (value){

                                },
                                )
                          ],
                        ),
                      ),
                      Text(
                          f.format(user.termsAccepted), style: TextStyle(fontSize: 12.0, color: Color(0x40000000)),)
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

