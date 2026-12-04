import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:prompting_client/prompting_client.dart';
import 'package:prompting_client_ui/app/prompt_model.dart';
import 'package:prompting_client_ui/pages/microphone/microphone_prompt_error.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:ubuntu_service/ubuntu_service.dart';

part 'microphone_prompt_data_model.freezed.dart';
part 'microphone_prompt_data_model.g.dart';

@freezed
abstract class MicrophonePromptData with _$MicrophonePromptData {
  factory MicrophonePromptData({
    required PromptDetailsMicrophone details,
    MicrophonePromptError? error,
  }) = _MicrophonePromptData;

  MicrophonePromptData._();
}

@riverpod
class MicrophonePromptDataModel extends _$MicrophonePromptDataModel {
  @override
  MicrophonePromptData build() {
    final details = ref.watch(currentPromptProvider) as PromptDetailsMicrophone;
    return MicrophonePromptData(
      details: details,
    );
  }

  PromptReply buildReply({required Action action, required Lifespan lifespan}) {
    return PromptReply.microphone(
      promptId: state.details.metaData.promptId,
      action: action,
      lifespan: lifespan,
      permissions: {DevicePermission.access},
    );
  }

  Future<PromptReplyResponse> saveAndContinue({
    required Action action,
    required Lifespan lifespan,
  }) async {
    final response = await getService<PromptingClient>()
        .replyToPrompt(buildReply(action: action, lifespan: lifespan));

    final error = switch (response) {
      PromptReplyResponseUnknown(message: final message) =>
        MicrophonePromptErrorUnknown(message),
      _ => null,
    };
    if (error != null) {
      state = state.copyWith(error: error);
    }
    return response;
  }
}
