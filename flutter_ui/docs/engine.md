# On-device engine

`IntelligenceEngine.predict` ([lib/services/intelligence_engine.dart](../lib/services/intelligence_engine.dart))
turns a `ReflectionInput` into a `PredictionResult` without a network call. It
is a hand-written approximation of the notebook model, not the trained XGBoost
model itself.

## Pipeline

1. **Priors.** Every state starts at a score of 1.0. Stress, energy, sleep, the
   face hint and the previous day's mood add or subtract from the scores of the
   states they point to.
2. **Text.** Each keyword from
   [emotion_lexicon.dart](../lib/services/emotion_lexicon.dart) found in the
   entry adds 3.0 to its state. Matching is on whole words with common endings,
   so "focus" matches "focused" but "ok" does not match "looked".
3. **Short entries.** Fewer than four words nudges `neutral` and `mixed` up.
4. **Probabilities.** Scores are clamped to -5..15 and passed through a softmax.
   The highest probability is the predicted state and its confidence.
5. **Uncertainty.** A reading is flagged uncertain when confidence is below 0.60
   or the entry is three words or fewer.
6. **Intensity (1-5).** Chosen from the state, with stress and energy raising or
   lowering it.
7. **Action and timing.** [decision_rules.dart](../lib/services/decision_rules.dart)
   maps state, intensity, energy and time of day to an action and when to do it.
8. **Message.** [support_message.dart](../lib/services/support_message.dart)
   picks the wording from the reading itself, so it does not change while the
   user is typing unless the reading changes.

## Decision rules

| Condition | Action | When |
| --- | --- | --- |
| Intensity 4+ and overwhelmed | `box_breathing` | now |
| Intensity 4+ and restless | `grounding` | within 15 min |
| Intensity 4+ and focused | `deep_work` | now |
| Intensity 4+ and calm | `deep_work` | within 15 min |
| Intensity 4+ and mixed | `journaling` | now |
| Energy 2 or lower | `rest` | now |
| Neutral | `light_planning` | later today |
| Restless | `movement` | within 15 min |
| Calm | `deep_work` | later today |
| Focused | `deep_work` | now |
| Anything else at night | `sound_therapy` | tonight |
| Otherwise | `light_planning` | later today |

The rows are checked in this order and the first match wins.

## Tests

`test/intelligence_engine_test.dart`, `test/decision_rules_test.dart` and
`test/support_message_test.dart` cover the pieces above.
