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

  final f = new DateFormat('dd-MM-yyyy');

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
                            child: Text("Welcome to Prevention Seatbelt Medic!", style: TextStyle(fontSize: 22.0, color: Colors.white, fontWeight: FontWeight.bold),),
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

                      Text("Thanks for using our services (“Services”). The Services are provided by Meridian Plastics (Pty) Ltd (“Meridian”), located at Unit 1 Redfort Business Park, 8 Kobalt Street, Alrode South, Alberton, 1457, South Africa.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("By using our Services, you are agreeing to these terms. Please read them carefully.\n\nOur Services are very diverse, so sometimes additional terms or product requirements (including age requirements) may apply. Additional terms will be available with the relevant Services, and those additional terms become part of your agreement with us if you use those Services.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),

                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("EULA", style: TextStyle(fontSize: 17.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),

                          Text("End-User License Agreement (\"Agreement\")", style: TextStyle(fontSize: 14.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),
                          Text("====================================", style: TextStyle(fontSize: 14.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),

                          Text("Last updated: July 19, 2019\n\nPlease read this End-User License Agreement (\"Agreement\") carefully before clicking the \"I Agree\" button, downloading or using Prevention Seatbelt Medic (\"Application\").\n\nBy clicking the \"I Agree\" button, downloading or using the Application, you are agreeing to be bound by the terms and conditions of this Agreement.\n\nThis Agreement is a legal agreement between you (either an individual or a single entity) and Prevention Seatbelt Medic and it governs your use of the Application made available to you by Prevention Seatbelt Medic.\n\nIf you do not agree to the terms of this Agreement, do not click on the \"I Agree\" button and do not download or use the Application.\n\nThe Application is licensed, not sold, to you by Prevention Seatbelt Medic for use strictly in accordance with the terms of this Agreement.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("Using our Services\n", style: TextStyle(fontSize: 17.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),

                          Text("You must follow any policies made available to you within the Services.\n\nDon’t misuse our Services. For example, don’t interfere with our Services or try to access them using a method other than the interface and the instructions that we provide. You may use our Services only as permitted by law, including applicable export and re-export control laws and regulations. We may suspend or stop providing our Services to you if you do not comply with our terms or policies or if we are investigating suspected misconduct.\n\nUsing our Services does not give you ownership of any intellectual property rights in our Services or the content you access. You may not use content from our Services unless you obtain permission from its owner or are otherwise permitted by law. These terms do not grant you the right to use any branding or logos used in our Services. Don’t remove, obscure, or alter any legal notices displayed in or along with our Services.\n\nOur Services display some content that is not Meridian’s. This content is the sole responsibility of the entity that makes it available. We may review content to determine whether it is illegal or violates our policies, and we may remove or refuse to display content that we reasonably believe violates our policies or the law.\n\nIn connection with your use of the Services, we may send you service announcements, administrative messages, and other information.\n\nOur Services are available on mobile devices. Do not use such Services in a way that distracts you and prevents you from obeying traffic or safety laws.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[

                          Text("Your Prevention Seatbelt Medic\n", style: TextStyle(fontSize: 17.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),

                          Text("You will need a Prevention Seatbelt Medic Account in order to use ourServices.\n\nTo protect your Prevention Seatbelt Medic Account, keep your password confidential. You are responsible for the activity that happens on or through your Prevention Seatbelt Medic Account. Try not to reuse your Prevention Seatbelt Medic Account password on third-party applications. If you learn of any unauthorized use of your password or Prevention Seatbelt Medic Account, please notify us immediately.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),


                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[

                          Text("Privacy Policy\n", style: TextStyle(fontSize: 17.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),

                          Text("Meridian’s privacy policies explain how we treat your personal data and protect your privacy when you use our Services. By using our Services, you agree that Meridian can use such data in accordance with our privacy policies.\n\nWe respond to alleged infringement and terminate accounts of repeat infringers according to the process set out in the U.S. Digital Millennium Copyright Act.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("When Meridian shares your information", style: TextStyle(fontSize: 15.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),
                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Text("We do not share your personal information with companies, organizations, or individuals outside of Meridian except in the following cases:", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),





                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("For external processing", style: TextStyle(fontSize: 17.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),
                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Text("We provide personal information to our affiliates and other trusted businesses or persons to process it for us, based on our instructions and in compliance with our Privacy Policy and any other appropriate confidentiality and security measures. For example, we use service providers to help us with customer support.", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("For legal reasons", style: TextStyle(fontSize: 17.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),

                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),

                      Text("We will share personal information outside of Meridian if we have a good-faith belief that access, use, preservation, or disclosure of the information is reasonably necessary to:", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),


                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text("• Meet any applicable law, regulation, legal process, or enforceable governmental request.\n\n• Enforce applicable Terms of Service, including investigation of potential violations\n\n• Detect, prevent, or otherwise address fraud, security, or technical issues.\n\n• Protect against harm to the rights, property or safety of Meridian, our users, or the public as required or permitted by law.\n\nWe may share non-personally identifiable information publicly and with our partners — like publishers, advertisers, developers, or rights holders. For example, we share information publicly to show trends about the general use of our services. We also allow specific partners to collect information from your browser or device for advertising and measurement purposes using their own cookies or similar technologies.\n\nWhen we receive formal written complaints, we respond by contacting the person who made the complaint. We work with the appropriate regulatory authorities, including local data protection authorities, to resolve any complaints regarding the transfer of your data that we cannot resolve with you directly.\n\nIf Meridian is involved in a merger, acquisition, or sale of assets, we’ll continue to ensure the confidentiality of your personal information and give affected users notice before personal information is transferred or becomes subject to a different privacy policy.\n", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                          Text("Changes to this policy\n", style: TextStyle(fontSize: 17.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),

                          Text("We change this Privacy Policy from time to time. We will not reduce your rights under this Privacy Policy without your explicit consent. We always indicate the date the last changes were published, and we offer access to archived versions for your review. If changes are significant, we’ll provide a more prominent notice (including, for certain services, email notification of Privacy Policy changes).\n", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),

                          Text("We build security into our services to protect your information\n", style: TextStyle(fontSize: 16.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),

                          Text("We work hard to protect your account from unauthorized access, alteration, disclosure, or destruction of information we hold, including:\n\n• We use encryption to keep your data private while in transit\n\n• We review our information collection, storage, and processing practices, including physical security measures, to prevent unauthorized access to our systems\n\n• We restrict access to personal information to Meridian employees, contractors, and agents who need that information in order to process it. Anyone with this access is subject to strict contractual confidentiality obligations and may be disciplined or terminated if they fail to meet these obligations.\n\n", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),

                          Text("Your Content in our Services\n", style: TextStyle(fontSize: 17.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),
                          Text("Some of our Services allow you to upload, submit, store, send or receive content. You retain ownership of any intellectual property rights that you hold in that content. In short, what belongs to you stays yours.\n\nWhen you upload, submit, store, send or receive content to or through our Services, you give Meridian (and those we work with) a worldwide license to use, host, store, reproduce, modify, create derivative works (such as those resulting from translations, adaptations or other changes we make so that your content works better with our Services), communicate, publish, publicly perform, publicly display and distribute such content. The rights you grant in this license are for the limited purpose of operating, promoting, and improving our Services, and to develop new ones. This license continues even if you stop using our Services.\n\nOur automated systems analyze your content. This analysis occurs as the content is sent, received, and when it is stored.\n\nYou can find more information about how Meridian uses and stores content in the privacy policy or additional terms for particular Services. If you submit feedback or suggestions about our Services, we may use your feedback or suggestions without obligation to you.\n", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),

                          Text("About Software in our Services\n", style: TextStyle(fontSize: 17.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),

                          Text("When a Service requires or includes downloadable software, this software may update automatically on your device once a new version or feature is available. Some Services may let you adjust your automatic update settings.\n\nMeridian gives you a personal, worldwide, non-assignable and non-exclusive license to use the software provided to you by meridian as part of the Services. This license is for the sole purpose of enabling you to use and enjoy the benefit of the Services as provided by Meridian, in the manner permitted by these terms. You may not copy, modify, distribute, sell, or lease any part of our Services or included software, nor may you reverse engineer or attempt to extract the source code of that software, unless laws prohibit those restrictions or you have our written permission.\n", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),

                          Text("Modifying and Terminating our Services\n", style: TextStyle(fontSize: 17.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),

                          Text("We are constantly changing and improving our Services. We may add or remove functionalities or features, and we may suspend or stop a Service altogether.\n\nYou can stop using our Services at any time, although we’ll be sorry to see you go. Meridian may also stop providing Services to you, add or create new limits to our Services at any time.\n\nWe believe that you own your data and preserving your access to such data is important. If we discontinue a Service, where reasonably possible, we will give you reasonable advance notice and a chance to get information out of that Service.\n", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),

                          Text("Our Warranties and Disclaimers\n", style: TextStyle(fontSize: 17.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),

                          Text("We provide our Services using a commercially reasonable level of skill and care and we hope that you will enjoy using them. But there are certain things that we don’t promise about our Services.\n\nOther than as expressly set out in these terms or additional terms, neither Meridian nor its suppliers or distributors make any specific promises about the Services. For example, we don’t make any commitments about the content within the Services, the specific functions of the Services, or their reliability, availability, or ability to meet your needs. We provide the Services “as is”.\n\nSome jurisdictions provide for certain warranties, like the implied warranty of merchantability, fitness for a particular purpose and non-infringement. To the extent permitted by law, we exclude all warranties.\n", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),

                          Text("Liability for our Services\n", style: TextStyle(fontSize: 17.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),
                          Text("When permitted by law, Meridian, and Meridian’s suppliers and distributors, will not be responsible for lost data, financial losses or indirect, special, consequential, exemplary, or punitive damages.\n\nIn all cases, Meridian, and its suppliers and distributors, will not be liable for any loss or damage that is not reasonably foreseeable.\n\nWe recognize that in some countries, you might have legal rights as a consumer. If you are using the Services for a personal purpose, then nothing in these terms or any additional terms limits any consumer legal rights which may not be waived by contract.\n", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),

                          Text("Business uses of our Services\n", style: TextStyle(fontSize: 17.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),

                          Text("If you are using our Services on behalf of a business, that business accepts these terms. It will hold harmless and indemnify meridian and its affiliates, officers, agents, and employees from any claim, suit or action arising from or related to the use of the Services or violation of these terms, including any liability or expense arising from claims, losses, damages, suits, judgments, litigation costs and attorneys’ fees.\n", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),

                          Text("About these Terms\n", style: TextStyle(fontSize: 17.0,fontWeight: FontWeight.bold, color: Color(0xb3000000)),),

                          Text("We may modify these terms or any additional terms that apply to a Service to, for example, reflect changes to the law or changes to our Services. You should look at the terms regularly. We’ll post notice of modifications to these terms on this page. We’ll post notice of modified additional terms in the applicable Service. Changes will not apply retroactively and will become effective no sooner than fourteen days after they are posted. However, changes addressing new functions for a Service or changes made for legal reasons will be effective immediately. If you do not agree to the modified terms for a Service, you should discontinue your use of that Service.\n\nIf there is a conflict between these terms and the additional terms, the additional terms will control for that conflict.\n\nThese terms control the relationship between Meridian and you. They do not create any third-party beneficiary rights.\n\nIf you do not comply with these terms, and we don’t take action right away, this doesn’t mean that we are giving up any rights that we may have (such as taking action in the future).\n\nIf it turns out that a particular term is not enforceable, this will not affect any other terms.\n\nFor information please email us: info@seatbeltmedic.com\n", style: TextStyle(fontSize: 14.0,color: Color(0xb3000000)),),
                        ],
                      ),
                      Padding(padding: EdgeInsets.symmetric(vertical: 10.0),),
                      
                      Container(
                        child: Row(
                          children: <Widget>[
                            Text("Agreed", style: TextStyle(fontSize: 14.0, color: Color(0xb3000000)),),
                            Checkbox(
                                activeColor: Color(0xffd30000),
                              value: true,
                              onChanged: (value){

                              },
                            )
                          ],
                        ),
                      ),
                      Text(f.format(user.termsAccepted.toLocal()), style: TextStyle(fontSize: 12.0, color: Color(0x40000000)),)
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

