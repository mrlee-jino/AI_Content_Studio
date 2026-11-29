
from pathlib import Path
from datetime import datetime

# Project directories
ROOT = Path(__file__).resolve().parent.parent
PROJECT = ROOT / "projects" / "video_001"
PLANNING = PROJECT / "01_planning"
SCRIPTS = PROJECT / "02_script"

PLANNING.mkdir(parents=True, exist_ok=True)
SCRIPTS.mkdir(parents=True, exist_ok=True)


def ask(question, default=""):
    answer = input(f"{question} [{default}]: ").strip()
    return answer if answer else default


def generate_prompt():
    print("\n================================")
    print("     AI CONTENT SCRIPT ENGINE")
    print("================================\n")

    topic = ask("Video topic")
    audience = ask("Target audience", "General audience")
    duration = ask("Desired duration", "3 minutes")
    language = ask("Language", "English")
    tone = ask("Narration tone", "Educational and engaging")
    style = ask("Storytelling style", "Visual storytelling")
    objective = ask("Main message of the video")
    platform = ask("Target platform", "YouTube, Facebook, TikTok")

    prompt = f"""
# AI VIDEO SCRIPT GENERATION

Act as a professional educational content writer
and storytelling scriptwriter.

## VIDEO INFORMATION

Topic: {topic}
Target Audience: {audience}
Desired Duration: {duration}
Language: {language}
Narration Tone: {tone}
Storytelling Style: {style}
Main Objective: {objective}
Target Platform: {platform}

## SCRIPT REQUIREMENTS

1. Start with a compelling hook.
2. Introduce the topic naturally.
3. Develop the discussion in a logical sequence.
4. Explain ideas clearly using relatable examples.
5. Maintain audience engagement throughout.
6. Use natural spoken language.
7. Avoid unnecessary repetition and filler.
8. End with a memorable conclusion.
9. Make the narration suitable for AI voice-over.
10. Do not include visual descriptions inside the narration.

## REQUIRED OUTPUT

Provide the following sections:

### 1. Video Title
Create an engaging title.

### 2. Content Outline
Show the complete discussion structure.

### 3. Full Narration Script
Write the complete narration from beginning to end.

### 4. Key Takeaways
List the most important lessons.

### 5. Estimated Video Duration
Estimate the duration based on the narration length
and a realistic speaking pace.

IMPORTANT:
Prioritize factual accuracy, coherent storytelling,
and meaningful content over unnecessary length.
"""

    filename = "script_generation_prompt.md"
    output = SCRIPTS / filename

    output.write_text(prompt.strip(), encoding="utf-8")

    # Save project planning information
    details = f"""# Video Planning

Topic: {topic}
Audience: {audience}
Duration: {duration}
Language: {language}
Tone: {tone}
Style: {style}
Objective: {objective}
Platform: {platform}

Created: {datetime.now().strftime("%Y-%m-%d %H:%M")}
"""

    (PLANNING / "topic.md").write_text(
        details, encoding="utf-8"
    )

    print("\nSUCCESS!")
    print(f"Prompt saved to: {output}")
    print(f"Planning saved to: {PLANNING / 'topic.md'}")

    print("\nNEXT ACTION:")
    print("1. Open script_generation_prompt.md")
    print("2. Copy its contents.")
    print("3. Paste into ChatGPT.")
    print("4. Save the generated narration as full_script.md")


if __name__ == "__main__":
    generate_prompt()
