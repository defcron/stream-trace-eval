# Streaming tool response evaluation
Synthetic, offline Promptfoo fixture showing how to detect a missing terminal event. Node 24.15 or newer is required for the pinned CLI.

Run `npx -y promptfoo@0.128.0 eval -c promptfooconfig.yaml --output results.json`.
The incomplete fixture is intentionally expected to fail. No model API key is needed. Review configurations before running them because provider and assertion files execute JavaScript.
