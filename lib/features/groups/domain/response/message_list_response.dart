

import 'package:hajj_tracking_app/features/groups/domain/models/group_data.dart';
import 'package:hajj_tracking_app/features/groups/domain/models/message_model.dart';

import '../../../map/domain/models/current_location.dart';

class MessageListResponse {

  List<MessageModel>? messagesList;

  MessageListResponse({required this.messagesList});

  factory MessageListResponse.fromJson(Map<String, dynamic> json) {
    return MessageListResponse(
      messagesList: json['messagesList'] == null ? null : List.from(json['messagesList']).map((item) => MessageModel?.fromJson(item)).toList(),
    );
  }

}