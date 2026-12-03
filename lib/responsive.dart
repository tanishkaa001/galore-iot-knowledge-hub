import 'dart:math' as math;

/// How many columns of at least [minItem] px fit in [width].
int colsFor(double width, double minItem, double gap, {int max = 99}) =>
    math.min(max, math.max(1, ((width + gap) / (minItem + gap)).floor()));

/// Width of one column when [width] is split into [cols] with [gap] between.
double itemWidth(double width, int cols, double gap) =>
    ((width - gap * (cols - 1)) / cols).floorToDouble();