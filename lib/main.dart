import 'package:flutter/material.dart';
void main()=>runApp(const ZunoApp());
const blue=Color(0xFF5795FF), bg=Color(0xFF080D18), panel=Color(0xFF121C2E);
class Device {
 const Device(this.name,this.brand,this.type,this.os,this.icon,{this.planned=false});
 final String name,brand,type,os; final IconData icon; final bool planned;
}
const devices=<Device>[
 Device('M5 Max MacBook Pro','Apple','Laptop','macOS',Icons.laptop_mac),
 Device('iPhone 18 Pro Max','Apple','Phone','iOS',Icons.phone_iphone,planned:true),
 Device('iPhone 18','Apple','Phone','iOS',Icons.phone_iphone,planned:true),
 Device('Samsung S26 Ultra','Samsung','Phone','One UI / Android',Icons.phone_android,planned:true),
 Device('Vivo X500 Pro Max','vivo','Phone','OriginOS / Android',Icons.phone_android,planned:true),
 Device('Galaxy Book 6','Samsung','Laptop','Windows',Icons.laptop_windows,planned:true),
 Device('Nokia 235 4G (2026)','Nokia','Feature phone','Feature OS',Icons.dialpad,planned:true),
 Device('Nokia 215 4G (2026)','Nokia','Feature phone','Feature OS',Icons.dialpad,planned:true),
 Device('Google Pixel 10 Pro XL','Google','Phone','Android',Icons.phone_android),
 Device('OnePlus 15','OnePlus','Phone','OxygenOS / Android',Icons.phone_android,planned:true),
 Device('Xiaomi 17 Ultra','Xiaomi','Phone','HyperOS / Android',Icons.phone_android,planned:true),
 Device('iPad Pro','Apple','Tablet','iPadOS',Icons.tablet_mac),
 Device('MacBook Air','Apple','Laptop','macOS',Icons.laptop_mac),
 Device('Microsoft Surface Pro','Microsoft','Tablet / PC','Windows',Icons.laptop_windows),
 Device('Google Pixel Fold','Google','Foldable','Android',Icons.phone_android),
 Device('Samsung Galaxy Z Fold','Samsung','Foldable','One UI / Android',Icons.phone_android),
 Device('Apple Watch Ultra','Apple','Watch','watchOS',Icons.watch),
 Device('Samsung Galaxy Watch Ultra','Samsung','Watch','Wear OS',Icons.watch),
];
class ZunoApp extends StatelessWidget {
 const ZunoApp({super.key});
 @override Widget build(BuildContext c)=>MaterialApp(title:'Zuno Devices',debugShowCheckedModeBanner:false,
 theme:ThemeData.dark(useMaterial3:true).copyWith(scaffoldBackgroundColor:bg,colorScheme:ColorScheme.fromSeed(seedColor:blue,brightness:Brightness.dark),cardColor:panel),
 home:const Home());
}
class Home extends StatefulWidget {const Home({super.key}); @override State<Home> createState()=>_HomeState();}
class _HomeState extends State<Home>{
 String category='All',query=''; int tab=0;
 final cats=['All','Phone','Laptop','Tablet','Foldable','Feature phone','Watch'];
 List<Device> get shown=>devices.where((d)=>(category=='All'||d.type==category)&&('${d.name} ${d.brand} ${d.os}'.toLowerCase().contains(query.toLowerCase()))).toList();
 @override Widget build(BuildContext c){
 final wide=MediaQuery.sizeOf(c).width>760;
 return Scaffold(body:SafeArea(child:Row(children:[
 if(wide)NavigationRail(selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),labelType:NavigationRailLabelType.all,destinations:const[
 NavigationRailDestination(icon:Icon(Icons.devices),label:Text('Devices')),NavigationRailDestination(icon:Icon(Icons.apps),label:Text('Apps')),NavigationRailDestination(icon:Icon(Icons.system_update),label:Text('Updates'))]),
 Expanded(child:CustomScrollView(slivers:[
 SliverToBoxAdapter(child:Padding(padding:const EdgeInsets.fromLTRB(22,20,22,12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Row(children:[Container(width:44,height:44,decoration:BoxDecoration(color:blue,borderRadius:BorderRadius.circular(14)),child:const Icon(Icons.devices_other)),const SizedBox(width:12),const Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('ZUNO DEVICES',style:TextStyle(fontWeight:FontWeight.w900,letterSpacing:2)),Text('Explore beyond your own devices',style:TextStyle(color:Colors.white54,fontSize:12))]))]),
 const SizedBox(height:28),Text(['Discover devices','App library','Updates'][tab],style:const TextStyle(fontSize:30,fontWeight:FontWeight.w800)),
 const SizedBox(height:8),const Text('Choose a device profile and launch its interactive environment.',style:TextStyle(color:Colors.white60)),
 const SizedBox(height:18),TextField(onChanged:(v)=>setState(()=>query=v),decoration:InputDecoration(hintText:'Search devices or brands',prefixIcon:const Icon(Icons.search),filled:true,fillColor:panel,border:OutlineInputBorder(borderRadius:BorderRadius.circular(15),borderSide:BorderSide.none))),
 const SizedBox(height:12),SizedBox(height:42,child:ListView(scrollDirection:Axis.horizontal,children:cats.map((x)=>Padding(padding:const EdgeInsets.only(right:8),child:ChoiceChip(label:Text(x),selected:category==x,onSelected:(_)=>setState(()=>category=x)))).toList())),
 const SizedBox(height:14),Container(width:double.infinity,padding:const EdgeInsets.all(18),decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xFF17376B),Color(0xFF17233D)]),borderRadius:BorderRadius.circular(20)),child:const Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('18 DEVICE PROFILES',style:TextStyle(color:Color(0xFFB8D2FF),fontSize:11,fontWeight:FontWeight.bold,letterSpacing:1.5)),SizedBox(height:8),Text('Your next device is one tap away.',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),SizedBox(height:5),Text('Interactive recreated environments first. Genuine emulation will be added where supported.',style:TextStyle(color:Colors.white70,fontSize:12))])),
 const SizedBox(height:22),Text(tab==0?'Device collection':tab==1?'Built-in app experiences':'Update service',style:const TextStyle(fontSize:20,fontWeight:FontWeight.bold)),const SizedBox(height:12),
 ]))),
 if(tab==0)SliverPadding(padding:const EdgeInsets.fromLTRB(22,0,22,28),sliver:SliverLayoutBuilder(builder:(c,cons){final n=cons.crossAxisExtent>950?3:cons.crossAxisExtent>560?2:1;return SliverGrid(delegate:SliverChildBuilderDelegate((c,i)=>DeviceCard(d:shown[i],tap:()=>Navigator.push(c,MaterialPageRoute(builder:(_)=>Simulator(d:shown[i])))),childCount:shown.length),gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:n,mainAxisExtent:178,crossAxisSpacing:12,mainAxisSpacing:12));})),
 if(tab==1)SliverPadding(padding:const EdgeInsets.all(22),sliver:SliverList.list(children:[Wrap(spacing:10,runSpacing:10,children:['Browser','Calculator','Calendar','Clock','Gallery','Files','Notes','Music','Settings','Messages'].map((x)=>Chip(avatar:const Icon(Icons.apps,size:17),label:Text(x))).toList()),const SizedBox(height:16),const Text('App experiences run inside supported simulated profiles. Native third-party compatibility depends on the selected OS environment.',style:TextStyle(color:Colors.white60))])),
 if(tab==2)SliverPadding(padding:const EdgeInsets.all(22),sliver:SliverList.list(children:[const Icon(Icons.cloud_sync_outlined,size:48,color:blue),const SizedBox(height:12),const Text('Update service ready for integration',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),const SizedBox(height:8),const Text('New device profiles, OS versions and app updates will be delivered through the Zuno update service.',style:TextStyle(color:Colors.white60))]))
 ])))
 ]))),
 bottomNavigationBar:wide?null:NavigationBar(backgroundColor:panel,selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),destinations:const[NavigationDestination(icon:Icon(Icons.devices),label:'Devices'),NavigationDestination(icon:Icon(Icons.apps),label:'Apps'),NavigationDestination(icon:Icon(Icons.system_update),label:'Updates')]));
 }
}
class DeviceCard extends StatelessWidget{
 const DeviceCard({super.key,required this.d,required this.tap});final Device d;final VoidCallback tap;
 @override Widget build(BuildContext c)=>Material(color:panel,borderRadius:BorderRadius.circular(18),child:InkWell(onTap:tap,borderRadius:BorderRadius.circular(18),child:Container(padding:const EdgeInsets.all(16),decoration:BoxDecoration(borderRadius:BorderRadius.circular(18),border:Border.all(color:Colors.white12)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Row(children:[Container(width:46,height:46,decoration:BoxDecoration(color:blue.withOpacity(.16),borderRadius:BorderRadius.circular(14)),child:Icon(d.icon,color:blue)),const Spacer(),Chip(label:Text(d.planned?'Planned':'Profile',style:const TextStyle(fontSize:10)),visualDensity:VisualDensity.compact)]),
 const Spacer(),Text(d.name,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:16)),const SizedBox(height:4),Text('${d.brand} • ${d.os}',style:const TextStyle(color:Colors.white60,fontSize:12)),const SizedBox(height:12),Row(children:[Text(d.type,style:const TextStyle(color:Colors.white54,fontSize:11)),const Spacer(),const Text('Explore  →',style:TextStyle(color:Color(0xFF9CC2FF),fontWeight:FontWeight.bold))])
 ]))));
}
class Simulator extends StatefulWidget{const Simulator({super.key,required this.d});final Device d;@override State<Simulator> createState()=>_SimulatorState();}
class _SimulatorState extends State<Simulator>{
 bool on=true,wifi=true;double brightness=75;String active='Home';
 final apps=['Browser','Calculator','Calendar','Clock','Gallery','Files','Notes','Music','Settings','Messages'];
 IconData ico(String a)=>{'Browser':Icons.language,'Calculator':Icons.calculate,'Calendar':Icons.calendar_month,'Clock':Icons.access_time,'Gallery':Icons.photo_library,'Files':Icons.folder,'Notes':Icons.note_alt,'Music':Icons.music_note,'Settings':Icons.settings,'Messages':Icons.chat}.entries.firstWhere((e)=>e.key==a).value;
 void launch(String a){setState(()=>active=a);showDialog(context:context,builder:(x)=>AlertDialog(backgroundColor:panel,title:Text(a),content:Text(a=='Settings'?'Wi-Fi: ${wifi?'On':'Off'}\nBrightness: ${brightness.round()}%':a=='Browser'?'Browser environment selected. Web access integration depends on platform support.':'$a is open in this recreated ${widget.d.os} profile.'),actions:[TextButton(onPressed:()=>Navigator.pop(x),child:const Text('Close'))]));}
 @override Widget build(BuildContext c){final compact=['Phone','Foldable','Feature phone','Watch'].contains(widget.d.type);return Scaffold(appBar:AppBar(title:Text(widget.d.name),actions:[IconButton(onPressed:()=>setState(()=>on=!on),icon:Icon(Icons.power_settings_new)),IconButton(onPressed:()=>setState(()=>active='Home'),icon:const Icon(Icons.home))]),body:Center(child:SingleChildScrollView(padding:const EdgeInsets.all(20),child:Column(children:[
 Container(width:compact?320:680,height:compact?570:440,padding:const EdgeInsets.all(15),decoration:BoxDecoration(color:Colors.black,borderRadius:BorderRadius.circular(compact?38:22),border:Border.all(color:Colors.white24,width:3)),child:on?Container(padding:const EdgeInsets.all(14),decoration:BoxDecoration(gradient:const LinearGradient(colors:[Color(0xFF152D53),Color(0xFF101827),Color(0xFF17223B)],begin:Alignment.topLeft,end:Alignment.bottomRight),borderRadius:BorderRadius.circular(22)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Row(children:[Text(TimeOfDay.now().format(c)),const Spacer(),Icon(wifi?Icons.wifi:Icons.wifi_off,size:16),const SizedBox(width:7),const Icon(Icons.battery_full,size:16)]),const Spacer(),Text(widget.d.brand,style:const TextStyle(color:Colors.white60)),Text(active,style:const TextStyle(fontSize:28,fontWeight:FontWeight.w800)),const SizedBox(height:16),
 Expanded(child:GridView.count(crossAxisCount:compact?3:5,children:apps.map((a)=>InkWell(onTap:()=>launch(a),child:Column(children:[Container(width:48,height:48,decoration:BoxDecoration(color:blue.withOpacity(.2),borderRadius:BorderRadius.circular(14)),child:Icon(ico(a),color:const Color(0xFFBBD4FF))),const SizedBox(height:5),Text(a,style:const TextStyle(fontSize:10))]))).toList())),
 Row(children:[IconButton(onPressed:()=>setState(()=>active='Home'),icon:const Icon(Icons.circle_outlined)),const Spacer(),IconButton(onPressed:()=>setState(()=>active='Recent apps'),icon:const Icon(Icons.crop_square)),IconButton(onPressed:()=>setState(()=>active='Back'),icon:const Icon(Icons.arrow_back))])
 ])):const Center(child:Text('Device powered off'))),
 const SizedBox(height:18),Wrap(spacing:9,runSpacing:9,children:[
 FilledButton.icon(onPressed:()=>setState(()=>on=!on),icon:const Icon(Icons.power_settings_new),label:Text(on?'Power off':'Power on')),
 OutlinedButton.icon(onPressed:()=>setState(()=>active='Home'),icon:const Icon(Icons.home),label:const Text('Home')),
 OutlinedButton.icon(onPressed:()=>setState(()=>wifi=!wifi),icon:Icon(wifi?Icons.wifi:Icons.wifi_off),label:Text('Wi-Fi ${wifi?'on':'off'}')),
 OutlinedButton.icon(onPressed:()=>showDialog(context:c,builder:(x)=>AlertDialog(title:const Text('Device profile'),content:Text('${widget.d.name}\n${widget.d.os}\n\nInteractive recreated profile; not genuine hardware emulation.'),actions:[TextButton(onPressed:()=>Navigator.pop(x),child:const Text('OK'))])),icon:const Icon(Icons.info_outline),label:const Text('About'))]),
 SizedBox(width:320,child:Row(children:[const Icon(Icons.brightness_6),Expanded(child:Slider(value:brightness,min:10,max:100,onChanged:(v)=>setState(()=>brightness=v)) ),Text('${brightness.round()}%')]))
 ]))));
 }
}
