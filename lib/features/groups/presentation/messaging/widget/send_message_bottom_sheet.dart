import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hajj_tracking_app/config/app_dimensions.dart';
import 'package:hajj_tracking_app/core/representation/custom_input_widget.dart';
import 'package:hajj_tracking_app/core/representation/main_button.dart';
import 'package:hajj_tracking_app/features/groups/presentation/messaging/viewController/messaging_controller.dart';
import 'package:get/get.dart';
import 'package:hajj_tracking_app/features/map/domain/models/current_location.dart';
import 'package:hajj_tracking_app/utils/common_methods.dart';

import '../../../../../config/colors.dart';
import '../../../../../config/strings.dart';
import '../../../../../core/representation/app_texts.dart';

class SendMessageBottomSheet extends StatefulWidget {
  static const int sentMsg = 1;
  static const int inboxMsg = 1;

  int messageType;

  SendMessageBottomSheet({
    super.key,
    required this.messageType,
  });

  @override
  SendMessageBottomSheetState createState() => SendMessageBottomSheetState();
}

class SendMessageBottomSheetState extends State<SendMessageBottomSheet> {
  MessagingController ctrl = Get.find();

  final _formKey = GlobalKey<FormState>();
  var msgTitleTextCtrl = TextEditingController();
  var msgBodyTextCtrl = TextEditingController();

  final _repSearchableSpinnerKey = GlobalKey<DropdownSearchState>();

  @override
  void initState() {
    super.initState();
    ctrl.sendMessageSuccess.listen((p0) {
      if (p0 && mounted) {

        Future.delayed(Duration(milliseconds: 100), () {
            if(Navigator.canPop(context)) Navigator.pop(context); // Close the bottom sheet
        });

      }
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppDimensions.getHeight(context, 90),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25.0),
          topRight: Radius.circular(25.0),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25.0),
                topRight: Radius.circular(25.0),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.only(start: 5, end: 5),
                  child: AppText(
                    text: Strings.sendMessage,
                    size: 16,
                    color: colorPrimary,
                  ),
                ),
                IconButton(
                    splashColor: Colors.transparent,
                    onPressed: () {
                      Navigator.pop(context);
                    }, // Close the bottom sheet
                    icon: Icon(Icons.close, size: 25, color: colorPrimaryDark)),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(10),
            child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            child: AppText(
                              text: Strings.members,
                              size: 12,
                            )),
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 0.1, horizontal: 4),
                          decoration: BoxDecoration(
                            color: colorPrimary1,
                            borderRadius: BorderRadius.circular(25.0),
                          ),
                          child: DropdownSearch<CurrentLocationModel?>(
                            key: _repSearchableSpinnerKey,
                            popupProps: PopupProps.menu(
                              showSelectedItems: true,
                              showSearchBox: true,
                              itemBuilder: _dropDownRepresentativeItemBuilder,
                              isFilterOnline: true,
                              searchFieldProps: TextFieldProps(
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white,
                                    border: const OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10))),
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 5, vertical: 5),
                                    hintText: Strings.search,
                                  ),
                                  style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.normal)),
                            ),
                            dropdownDecoratorProps: DropDownDecoratorProps(
                              dropdownSearchDecoration: InputDecoration(
                                  filled: true,
                                  fillColor: Colors.transparent,
                                  border: InputBorder.none,
                                  hintText: Strings.search,
                                  contentPadding:
                                      EdgeInsets.symmetric(horizontal: 10)),
                              textAlignVertical: TextAlignVertical.center,
                            ),
                            items: ctrl.membersList.map((item) {
                              return CurrentLocationModel(
                                userName: item.userName,
                                memberId: item.memberId,
                                userID: item.memberId,
                                creatorFlag: item.creatorFlag,
                              );
                            }).toList(),
                            selectedItem: ctrl.selectedMember.value,
                            onChanged: (selectedRep) async {
                              if (selectedRep != null) {
                                ctrl.onMemberSelected(selectedRep);
                              }
                            },
                            dropdownBuilder: _dropDownRepresentativeItem,
                            dropdownButtonProps: const DropdownButtonProps(
                                icon: Icon(Icons.expand_more),
                                padding: EdgeInsets.all(1)),
                            compareFn: (item, selectedItem) {
                              return false;
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    CustomInputWidget(
                      kController: msgTitleTextCtrl,
                      hintText: Strings.msgTitle,
                      maxLines: 1,
                      validator: (value) {
                        if (value == null || value.isEmpty)
                          return Strings.enterValue;
                        return null;
                      },
                      onSaved: (newValue) {},
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    CustomInputWidget(
                      kController: msgBodyTextCtrl,
                      hintText: Strings.msgContent,
                      maxLines: 5,
                      validator: (value) {
                        if (value == null || value.isEmpty)
                          return Strings.enterValue;
                        return null;
                      },
                      onSaved: (newValue) {},
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    Obx(() => ctrl.isMessageSending.value
                        ? CircularProgressIndicator(
                            color: Colors.green,
                          )
                        : MainButton(
                            suffixWidget: Icon(
                              Icons.send,
                              color: Colors.white,
                              size: 25,
                            ),
                            text: Strings.send,
                            onTap: () {
                              if (ctrl.selectedMember.value == null) {
                                CommonMethods.showMySnackBar(
                                    context, Text(Strings.chooseMember));
                              } else {
                                if (_formKey.currentState!.validate()) {
                                  // send message
                                  ctrl.sendMessage(
                                      msgTitleTextCtrl.text,
                                      msgBodyTextCtrl.text,
                                      ctrl.selectedMember.value!.memberId!);
                                }
                              }
                            }))
                  ],
                )),
          )
        ],
      ),
    );
  }

  Widget _dropDownRepresentativeItem(
      BuildContext context, CurrentLocationModel? item) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
      child: (item == null)
          ? AppText(text: Strings.chooseMember, size: 14, color: Colors.black38)
          : Row(
              children: [
                Icon(
                  Icons.person,
                  color: colorPrimary,
                  size: 20,
                ),
                SizedBox(width: 5),
                AppText(
                    text: item.userName.toString(),
                    size: 14,
                    color: Colors.black38)
              ],
            ),
    );
  }

  Widget _dropDownRepresentativeItemBuilder(
      BuildContext context, CurrentLocationModel? item, bool isSelected) {
    return Container(
        margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
        decoration: !isSelected
            ? null
            : BoxDecoration(
                border: Border.all(color: Theme.of(context).primaryColor),
                borderRadius: BorderRadius.circular(5),
                color: Colors.white,
              ),
        child: Padding(
          padding: EdgeInsets.all(5),
          child: Row(
            children: [
              Icon(
                Icons.person,
                color: Colors.black,
                size: 20,
              ),
              const SizedBox(width: 5),
              AppText(
                  text: item?.userName.toString(),
                  size: 14,
                  color: Colors.black38)
            ],
          ),
        ));
  }
}
