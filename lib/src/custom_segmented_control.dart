import 'package:material_ui/material_ui.dart';
import 'package:ui_kit/ui_kit.dart';

/// One option of a [CustomSegmentedControl].
class CustomSegment<T> {
  final T value;
  final String label;

  /// Something new behind this segment: a small dot beside the label.
  final bool dot;

  /// Already done (a journal part written): a check before the label.
  final bool done;

  const CustomSegment({required this.value, required this.label, this.dot = false, this.done = false});
}

/// A segmented control: a pill track holding equal segments, the selected
/// one in ink. Each segment
/// is at least 44 px tall and announces itself as a selected/unselected
/// button.
class CustomSegmentedControl<T> extends StatelessWidget {
  final List<CustomSegment<T>> segments;
  final T? selected;
  final ValueChanged<T>? onChanged;

  /// The selected pill and its text (a section's colour); null: ink.
  final Color? selectedColor;
  final Color? selectedForeground;

  /// The track; null: the line colour.
  final Color? trackColor;

  /// Segments as wide as their labels (a long one next to short ones) instead
  /// of equal widths.
  final bool fitLabels;

  const CustomSegmentedControl({
    super.key,
    required this.segments,
    required this.selected,
    this.onChanged,
    this.selectedColor,
    this.selectedForeground,
    this.trackColor,
    this.fitLabels = false,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return DecoratedBox(
      //* A pill track, the picked one in ink.
      //* a ChipTheme's backgroundColor is the track when no trackColor is given
      decoration: BoxDecoration(color: trackColor ?? ChipTheme.of(context).backgroundColor ?? tokens.line, borderRadius: BorderRadius.circular(kPillRadius)),
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Row(
          children: [
            for (final segment in segments)
              Expanded(
                //* fitLabels: the share of the width follows the label's length, plus
                //* room for the padding, so a long word gets air and a short one stays a pill
                flex: fitLabels ? segment.label.length + 6 : 1,
                child: CustomSegmentButton(
                  selectedColor: selectedColor,
                  selectedForeground: selectedForeground,
                  label: segment.label,
                  dot: segment.dot,
                  done: segment.done,
                  isSelected: segment.value == selected,
                  onTap: onChanged == null ? null : () => onChanged!(segment.value),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
