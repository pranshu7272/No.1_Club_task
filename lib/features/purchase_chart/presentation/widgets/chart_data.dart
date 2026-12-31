import 'package:flutter/painting.dart';

/// Colours of the three visible faces of a segment.
class SegmentStyle {
  const SegmentStyle(this.left, this.right, this.top);

  final Color left;
  final Color right;
  final Color top;
}

/// Vertical extent of a segment, measured on the reference image.
class Segment {
  const Segment(this.top, this.bottom);

  final double top;
  final double bottom;
}

class YearColumn {
  const YearColumn(this.year, this.x, this.segments);

  final String year;
  final double x;

  /// Ordered bottom to top, matching [segmentStyles].
  final List<Segment> segments;
}

const segmentStyles = [
  SegmentStyle(Color(0xFF5C62A5), Color(0xFF7B80C4), Color(0xFF9CA3F5)),
  SegmentStyle(Color(0xFF743DA0), Color(0xFF9253C4), Color(0xFFB27FE0)),
  SegmentStyle(Color(0xFFA6CEDF), Color(0xFFBDE3F3), Color(0xFFD1F1FD)),
];

const yearColumns = [
  YearColumn('2018', 170, [
    Segment(281, 334),
    Segment(226, 268),
    Segment(167, 214),
  ]),
  YearColumn('2019', 290, [
    Segment(270, 334),
    Segment(213, 255),
    Segment(141, 200),
  ]),
  YearColumn('2020', 410, [
    Segment(257, 334),
    Segment(199, 241),
    Segment(116, 187),
  ]),
];

/// Axis label and its vertical position.
const axisLabels = {
  '50M': 114.0,
  '10M': 168.0,
  '5M': 221.0,
  '1M': 274.0,
  '1L': 328.0,
};
