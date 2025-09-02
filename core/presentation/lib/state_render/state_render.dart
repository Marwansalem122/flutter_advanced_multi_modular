import 'package:flutter/material.dart';
import 'package:presentation/state_render/state_render_type.dart';

class StateRender extends StatelessWidget {
  final StateRenderType stateRenderType;
  final String message;
  final String title;
  bool isDialogDismissed = false;
  bool isDialogShowing = false;
  final VoidCallback? retryActionFunction;

  StateRender({
    super.key,
    required this.stateRenderType,
    this.message = "Loading.....",
    this.title = "Error",
    this.retryActionFunction,
  });

  @override
  Widget build(BuildContext context) {
    if (isDialogShowing) {
      isDialogDismissed = false;
      return Container();
    }
    if (isDialogDismissed) {
      isDialogShowing = false;
      return Container();
    }
    if (_isThereCurrentDialogShowing(context)) {
      Navigator.of(
        context,
        rootNavigator: true,
      ).pop(true); // Close the previous dialog if exists
    }
    switch (stateRenderType) {
      case StateRenderType.fullScreenLoadingState:
        return _showFullScreenContent(_buildLoadingWidget());
      case StateRenderType.fullScreenErrorState:
        return _showFullScreenContent(_buildErrorWidget(showRetryButton: true));
      case StateRenderType.popUpLoadingState:
        return _showPopUpDialog(context, _buildLoadingWidget());
      case StateRenderType.popUpErrorState:
        if (_isThereCurrentDialogShowing(context)) {
          Navigator.of(
            context,
            rootNavigator: true,
          ).pop(true); // Close the previous dialog if exists
          return Container(); // keep the screen content behind the Dialog
        } else {
          return _showPopUpErrorDialog(context, _buildErrorWidget());
        }

      case StateRenderType.contentLoadingState:
        return Center(child: CircularProgressIndicator());
      case StateRenderType.emptyState:
        return _showFullScreenContent(_buildEmptyWidget());
      case StateRenderType.contentState:
        return Center(child: Text('Content loaded successfully'));
      case StateRenderType.none:
        return SizedBox.shrink();
    }
  }

  //It checks if a dialog is currently being shown on top of the current context. If so, it returns true.
  bool _isThereCurrentDialogShowing(BuildContext context) =>
      ModalRoute.of(context)?.isCurrent != true;

  Widget _buildLoadingWidget() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircularProgressIndicator(),
        SizedBox(height: 10),
        Text(message, style: TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _buildErrorWidget({bool showRetryButton = false}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.error_outline, color: Colors.red, size: 70),
        SizedBox(height: 10),
        Text(
          title,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Text(message),
        if (showRetryButton)
          ElevatedButton(
            onPressed: retryActionFunction ?? () {},
            child: Text('Retry'),
          ),
      ],
    );
  }

  //This method shows a pop-up loading dialog or pop-up error dialog based on content
  Widget _showPopUpDialog(BuildContext context, Widget content) {
    if (!_isThereCurrentDialogShowing(context)) {
      isDialogShowing = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) {
            return AlertDialog(content: content);
          },
        ).then((value) {
          isDialogShowing = false;
        });
      });
    }
    return Container(); //keep the screen content behind the Dialog
  }

  Widget _showPopUpErrorDialog(BuildContext context, Widget content) {
    if (!_isThereCurrentDialogShowing(context)) {
      isDialogShowing = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) {
            return AlertDialog(
              content: content,
              actions: [
                TextButton(
                  onPressed: () {
                    isDialogDismissed = true;
                    Navigator.of(
                      context,
                      rootNavigator: true,
                    ).pop(true); // Close the dialog
                  },
                  child: Text('Close', style: TextStyle(color: Colors.blue)),
                ),
              ],
            );
          },
        ).then((value) {
          isDialogShowing = false;
        });
      });
    }
    return Container(); //keep the screen content behind the Dialog
  }

  Widget _showFullScreenContent(Widget content) {
    return Container(
      color: Colors.white,
      child: Center(child: content),
    );
  }

  Widget _buildEmptyWidget() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.inbox, color: Colors.grey, size: 70),
        SizedBox(height: 10),
        Text('No data available', style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}
