/// Rule-based decision layer from Model.ipynb: turns a reading into a
/// suggested action and when to take it.
Map<String, String> decideAction({
  required String state,
  required int intensity,
  required int stress,
  required int energy,
  required String time,
}) {
  state = state.toLowerCase();

  // HIGH INTENSITY
  if (intensity >= 4) {
    if (state == 'overwhelmed' || state == 'stressed') {
      return {'action': 'box_breathing', 'timing': 'now'};
    } else if (state == 'restless') {
      return {'action': 'grounding', 'timing': 'within_15_min'};
    } else if (state == 'focused') {
      return {'action': 'deep_work', 'timing': 'now'};
    } else if (state == 'calm') {
      return {'action': 'deep_work', 'timing': 'within_15_min'};
    } else if (state == 'mixed') {
      return {'action': 'journaling', 'timing': 'now'};
    }
  }

  // LOW ENERGY
  if (energy <= 2) {
    return {'action': 'rest', 'timing': 'now'};
  }

  // MODERATE CASES
  if (state == 'neutral') {
    return {'action': 'light_planning', 'timing': 'later_today'};
  }
  if (state == 'restless') {
    return {'action': 'movement', 'timing': 'within_15_min'};
  }
  if (state == 'calm') {
    return {'action': 'deep_work', 'timing': 'later_today'};
  }
  if (state == 'focused') {
    return {'action': 'deep_work', 'timing': 'now'};
  }

  // NIGHT
  if (time == 'night') {
    return {'action': 'sound_therapy', 'timing': 'tonight'};
  }

  return {'action': 'light_planning', 'timing': 'later_today'};
}
