import 'package:flutter/widgets.dart';
import 'package:org_flutter/org_flutter.dart';
import 'package:orgro/src/util.dart';

typedef MessageBuilder = String Function(BuildContext);

class OrgroError implements Exception {
  factory OrgroError.from(dynamic obj) {
    switch (obj) {
      case OrgError():
        return switch (obj) {
          OrgParserError(result: final result) => OrgroError(
            'Parser error',
            localizedMessage: (context) =>
                context.l10n.errorOrgParser(result.toString()),
          ),
          OrgExecutionError(code: final code, cause: final cause) => OrgroError(
            'Execution error',
            localizedMessage: (context) =>
                context.l10n.errorOrgExecution(cause.toString(), code),
          ),
          OrgTimeoutError(code: final code, timeLimit: final limit) =>
            OrgroError(
              'Timeout error',
              localizedMessage: (context) =>
                  context.l10n.errorOrgTimeout(limit.inMilliseconds, code),
            ),
          OrgArgumentError(item: final item) => OrgroError(
            'Argument error',
            localizedMessage: (context) =>
                context.l10n.errorOrgArgument(item.toString()),
          ),
        };
      default:
        return OrgroError(obj.toString());
    }
  }

  OrgroError(this.message, {MessageBuilder? localizedMessage})
    : localizedMessage = localizedMessage ?? ((_) => message.toString());

  final Object message;
  final MessageBuilder localizedMessage;

  @override
  String toString() => message.toString();
}
