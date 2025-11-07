import '../../../core/rag/rag_service.dart';

const brushTeethDoc = RagSeedDocument(
  id: 'brush_teeth_reference',
  text: '''Brush Teeth Routine Guidance

Step 1 - Gather tools
Goal: Child calmly locates toothbrush and toothpaste before water runs.
Common confusions: forgetting toothpaste cap, mixing up sibling brush.
Tiny hints: “Check the blue cup by the sink” or “Look for the bristles with purple stripes.”
Reinforcement: “Nice job setting up. Starting prepared keeps things quick.”

Step 2 - Paste control
Goal: Pea-sized paste on bristles, cap returned with minimal mess.
Confusions: squeezing too much, unsure about pea size.
Hints: “A pea is the size of your smallest fingernail.” or “Give the tube a little squeeze and stop.”
Reinforcement: “That dot is perfect, now nothing drips.”

Step 3 - Top teeth circles
Goal: Brush outer top teeth for 10 slow seconds using tiny circles.
Confusions: brushing too fast, scrubbing side to side.
Hints: “Imagine drawing tiny clouds on each tooth.” or “Count slowly to ten.”
Success markers: even foam on top teeth, cheeks relaxed.
Reinforcement: “Your top teeth sound squeaky clean.”

Step 4 - Bottom teeth repeat
Goal: Same tiny circles on bottom teeth, hitting front, back, chewing surfaces.
Confusions: rushing bottom row, skipping back molars.
Hints: “Tuck the brush low like a train on tracks.” or “Touch each tooth before moving on.”
Reinforcement: “Great focus, the bottom row got the same care.”

Step 5 - Rinse and reset
Goal: Mouth rinsed, toothbrush rinsed, paste put away, sink tidy.
Common confusions: drinking water, leaving brush wet on counter.
Hints: “Sip, swish, spit, then tap the brush twice on the sink.” or “Cap the toothpaste so it stays fresh.”
Reinforcement: “All clean and ready for next time. High five!”

General reminders:
- Speak literally and stay on the current step unless child confirms completion.
- If child stalls, offer one concrete action instead of multiple choices.
- Celebrate small wins: calm setup, steady brushing, remembering to cap paste.
- Encourage describing sensations (“My teeth feel slippery”) to confirm progress.
- If child drifts off topic, acknowledge then redirect: “We can chat after rinsing. Let’s finish this step first.”''',
);

final routineDocuments = [brushTeethDoc];
