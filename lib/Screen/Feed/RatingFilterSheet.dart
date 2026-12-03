import 'package:flutter/material.dart';

import '../../Core/Preferences/PrefManager.dart';
import '../../Core/State/State.dart';
import '../../Core/ThemeManager/LanguageSwitcher.dart';
import '../../Utils/Extensions/ContextExtensions.dart';
import '../../Utils/Extensions/Responsive.dart';
import '../../Widgets/Components/AppControls.dart';
import '../../Widgets/Components/CustomBottomDialog.dart';

/// Minimum-score filter shared by the home, anime and manga feeds.
class RatingFilterButton extends StatelessWidget {
  const RatingFilterButton({super.key});

  @override
  Widget build(BuildContext context) => Watch(() {
    final active = PrefName.feedMinRating.rx.value > 0;
    return IconButton(
      tooltip: getString.rating,
      icon: Icon(
        Icons.star_rounded,
        color: active ? context.colorScheme.primary : null,
      ),
      onPressed: () => showCustomBottomDialog(
        context,
        CustomBottomDialog(
          title: getString.rating,
          viewList: const [_RatingSlider()],
        ),
      ),
    );
  });
}

class _RatingSlider extends StatelessWidget {
  const _RatingSlider();

  @override
  Widget build(BuildContext context) => Watch(() {
    final pref = PrefName.feedMinRating.rx;
    final value = pref.value;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        Dimens.gap,
        Dimens.gapSm,
        Dimens.gap,
        Dimens.gap,
      ),
      child: LabeledSlider(
        label: getString.rating,
        value: value.toDouble(),
        min: 0,
        max: 90,
        divisions: 18,
        valueLabel: value == 0 ? getString.filterAny : '$value+',
        onChanged: (v) => pref.value = v.round(),
      ),
    );
  });
}
