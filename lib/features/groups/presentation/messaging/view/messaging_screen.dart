import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/config/colors.dart';
import 'package:hajj_tracking_app/features/groups/presentation/messaging/widget/message_details_dialog.dart';
import '../../../../../config/strings.dart';
import '../../../../../core/representation/app_texts.dart';
import '../viewController/messaging_controller.dart';
import '../widget/message_widget.dart';
import '../widget/send_message_bottom_sheet.dart';


class MessagingScreen extends StatefulWidget {
  const MessagingScreen({super.key});
  @override
  MessagingScreenState createState() => MessagingScreenState();
}

class MessagingScreenState extends State<MessagingScreen> {
  MessagingController ctrl = Get.find();


  @override
  void initState() {
    super.initState();
  }

  Future<void> _refreshData() async {
    ctrl.getMessagesFromServer();
  }


  @override
  Widget build(BuildContext context) {
    return
      Scaffold(
          appBar: AppBar(
            title: Text(tr(Strings.messages)),
            leading: IconButton(
              color: Colors.white,
              icon: const Icon(Icons.arrow_back_ios_rounded),
              onPressed: () { Get.back(); },
            ),
          ),

          body:
          Stack(
            alignment: AlignmentDirectional.center,
            children: [

              Obx(() => Visibility(
                  visible: !ctrl.isDataLoading.value &&  ctrl.filteredMessagesList.isEmpty,
                  child: Center(child: AppText(text: tr(Strings.noData), color: Colors.black,)))
              ),


              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [ _tabWidget() ]),

                  Obx(() =>
                  ctrl.isSuccess.value?
                      Expanded(
                        child: RefreshIndicator(
                          onRefresh: _refreshData,
                          child: ListView.builder(
                            itemCount: ctrl.filteredMessagesList.length,
                            shrinkWrap: true,
                            padding: const EdgeInsets.symmetric(vertical: 1.5),
                            scrollDirection: Axis.vertical,
                            itemBuilder: (context, index) {
                              return MessageWidget(
                                viewType: ctrl.selectedTab.value,
                                messageModel: ctrl.filteredMessagesList[index],
                                msgClick: MessageItemClick(
                                  onMsgSelected: (p0) {

                                    if(ctrl.selectedTab.value==MessagingController.inboxMsg){
                                      ctrl.updateMessageStatus(p0.msgID!);
                                    }


                                    showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (BuildContext context) {
                                        return MessageDetailsDialog(
                                          model: ctrl.filteredMessagesList[index],
                                          msgType: ctrl.selectedTab.value,);
                                      },
                                    );

                                    },
                                ),
                              );
                            },
                          ),
                        ),
                      ):Container()
                  )

                ]),


              Obx(() => Visibility(
                  visible: ctrl.isDataLoading.value,
                  child: Center(child: CircularProgressIndicator(color: Colors.green,)))
              )
            ],
          ),


        floatingActionButton:
            FloatingActionButton(
              shape: CircleBorder(),
              backgroundColor: colorPrimary,
              foregroundColor: Colors.white,
              heroTag: 'sendMsgBtn',
              child: const Icon(Icons.edit_note, color: Colors.white,),
              onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (BuildContext context) { return SendMessageBottomSheet( messageType: 1); },
              );
            },
            ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      );
  }




  _tabWidget(){
    return
      Container(
        margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        width: 200, // Set the height of the TabBar
        alignment: AlignmentDirectional.topCenter,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: DefaultTabController(
          length: 2,
          child: TabBar(
              onTap: (value) {
                ctrl.changeMessagesTab(value);
              },
              labelPadding: const EdgeInsets.symmetric(horizontal: 8.0),
              indicatorPadding: const EdgeInsets.symmetric(horizontal: 7.0),
              padding: const EdgeInsets.symmetric(horizontal: 5),
              labelColor: Colors.white,
              unselectedLabelColor: colorPrimaryDark,
              indicatorColor: Colors.transparent, // Remove the indicator
              labelStyle: const TextStyle(fontSize: 16, fontFamily: 'Cairo'),
              isScrollable: false,
              splashFactory: NoSplash.splashFactory,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: RoundedRectTabIndicator(
                  color: colorPrimaryDark, // Color of the indicator
                  radius: 30.0, // Radius of the rounded corners
                  width: 120, // Width of the indicator
                  height: 5),
              tabs: [
                Tab(text: tr(Strings.inboxMsg), ),
                Tab(text: tr(Strings.sentMsg),),
              ]),
        ),
      );

  }

}





class RoundedRectTabIndicator extends Decoration {
  final BoxPainter _painter;

  RoundedRectTabIndicator({
    required Color color,
    required double radius,
    required double width,
    required double height}) : _painter = _RoundedRectPainter(color, radius, width, height);

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) {
    return _painter;
  }
}

class _RoundedRectPainter extends BoxPainter {
  final Paint _paint;
  final double _radius;
  final double _width;
  final double _height; // Added height property

  _RoundedRectPainter(Color color, double radius, double width, double height)
      : _paint = Paint()
    ..color = color
    ..style = PaintingStyle.fill,
        _radius = radius,
        _width = width * 1.5,
        _height = height * 1.5; // Stored height value

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final rect = offset & configuration.size!;
    final adjustedRect = Rect.fromLTRB(
      rect.left + _width / 2,
      rect.top + _height / 2, // Adjusted top position using height
      rect.right - _width / 2,
      rect.bottom - _height / 2, // Adjusted bottom position using height
    ); // Adjusted rectangle to account for stroke width
    final adjustedRadius =
    Radius.circular(_radius); // Adjusted radius for height

    canvas.drawRRect(
        RRect.fromRectAndRadius(adjustedRect, adjustedRadius), _paint);
  }
}
