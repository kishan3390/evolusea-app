import 'package:fimber_io/fimber_io.dart';
import 'package:json_annotation/json_annotation.dart';

part 'analytics_route_arguments.g.dart';

/// The `AnalyticsRouteArguments` is a helper class. It is used to extract the arguments from a route and pass them to the
/// analytics service.
/// The `AnalyticsRouteArguments` class is used by the `RouterAnalyticsObserver` class
/// to extract the arguments from a route and log them as part of an ScreenView analytics event.
@JsonSerializable()
class AnalyticsRouteArguments {
  const AnalyticsRouteArguments({
    this.className,
    this.eventName,
    this.activityName,
  });

  @JsonKey(includeIfNull: false)
  final String? className;

  @JsonKey(includeIfNull: false)
  final String? eventName;

  @JsonKey(includeIfNull: false)
  final String? activityName;

  Map<String, dynamic> toJson() => _$AnalyticsRouteArgumentsToJson(this);

  static AnalyticsRouteArguments? fromJson(Map<String, dynamic> json) {
    try {
      return _$AnalyticsRouteArgumentsFromJson(json);
    } catch (error) {
      Fimber.e('Error parsing route arguments', ex: error);

      return null;
    }
  }
}
