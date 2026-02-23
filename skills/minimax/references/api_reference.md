# Minimax - Api Reference

**Pages:** 27

---

## 查询语音生成任务状态

**URL:** https://platform.minimaxi.com/docs/api-reference/speech-t2a-async-query

---

## 创建异步语音合成任务

**URL:** https://platform.minimaxi.com/docs/api-reference/speech-t2a-async-create

---

## 音色快速复刻（Voice Cloning）

**URL:** https://platform.minimaxi.com/docs/api-reference/voice-cloning-intro

**Contents:**
- ​支持模型
- ​接口说明
- ​语音调试台
- 语音调试台
- ​官方 MCP

---

## 文件下载

**URL:** https://platform.minimaxi.com/docs/api-reference/file-management-retrieve-content

---

## 文件删除

**URL:** https://platform.minimaxi.com/docs/api-reference/file-management-delete

---

## 音乐生成 (Music Generation)

**URL:** https://platform.minimaxi.com/docs/api-reference/music-generation

---

## 同步语音合成 HTTP

**URL:** https://platform.minimaxi.com/docs/api-reference/speech-t2a-http

---

## 上传复刻音频

**URL:** https://platform.minimaxi.com/docs/api-reference/voice-cloning-uploadcloneaudio

---

## 音色快速复刻

**URL:** https://platform.minimaxi.com/docs/api-reference/voice-cloning-clone

---

## Anthropic API 兼容

**URL:** https://platform.minimaxi.com/docs/api-reference/text-anthropic-api

**Contents:**
- ​快速开始
  - ​1. 安装 Anthropic SDK
  - ​2. 配置环境变量
  - ​3. 调用 API
  - ​4. 特别注意
- ​支持的模型
- ​兼容性说明
  - ​支持的参数
  - ​Messages 字段支持
- ​示例代码

**Examples:**

Example 1 (unknown):
```unknown
pip install anthropic
```

Example 2 (unknown):
```unknown
export ANTHROPIC_BASE_URL=https://api.minimaxi.com/anthropic
export ANTHROPIC_API_KEY=${YOUR_API_KEY}
```

Example 3 (unknown):
```unknown
import anthropic

client = anthropic.Anthropic()

message = client.messages.create(
    model="MiniMax-M2",
    max_tokens=1000,
    system="You are a helpful assistant.",
    messages=[
        {
            "role": "user",
            "content": [
                {
                    "type": "text",
                    "text": "Hi, how are you?"
                }
            ]
        }
    ]
)

for block in message.content:
    if block.type == "thinking":
        print(f"Thinking:\n{block.thinking}\n")
    elif block.type == "text":
        print(f"Text:\n{block.text}\n")
```

Example 4 (unknown):
```unknown
import anthropic

client = anthropic.Anthropic()

print("Starting stream response...\n")
print("=" * 60)
print("Thinking Process:")
print("=" * 60)

stream = client.messages.create(
    model="MiniMax-M2",
    max_tokens=1000,
    system="You are a helpful assistant.",
    messages=[
        {"role": "user", "content": [{"type": "text", "text": "Hi, how are you?"}]}
    ],
    stream=True,
)

reasoning_buffer = ""
text_buffer = ""

for chunk in stream:
    if chunk.type == "content_block_start":
        if hasattr(chunk, "content_block") and chunk.content_block:
            if chunk.content_block.type == "text":
                print("\n" + "=" * 60)
                print("Response Content:")
                print("=" * 60)

    elif chunk.type == "content_block_delta":
        if hasattr(chunk, "delta") and chunk.delta:
            if chunk.delta.type == "thinking_delta":
                # 流式输出 thinking 过程
                new_thinking = chunk.delta.thinking
                if new_thinking:
                    print(new_thinking, end="", flush=True)
                    reasoning_buffer += new_thinking
            elif chunk.delta.type == "text_delta":
                # 流式输出文本内容
                new_text = chunk.delta.text
                if new_text:
                    print(new_text, end="", flush=True)
                    text_buffer += new_text

print("\n")
```

---

## 异步长文本语音生成（T2A Async）

**URL:** https://platform.minimaxi.com/docs/api-reference/speech-t2a-async-intro

**Contents:**
- ​支持模型
- ​接口说明
- ​支持语言
- ​官方 MCP

---

## 同步语音合成 WebSocket

**URL:** https://platform.minimaxi.com/docs/api-reference/speech-t2a-websocket

---

## M2 工具使用 & Interleaved Thinking

**URL:** https://platform.minimaxi.com/docs/api-reference/text-m2-function-call-refer

**Contents:**
- M2 工具使用 & Interleaved Thinking

---

## Prompt 缓存

**URL:** https://platform.minimaxi.com/docs/api-reference/text-prompt-caching

**Contents:**
- ​Anthropic API 兼容的 Cache 说明
- ​快速开始
- ​Prompt 缓存的工作原理
- ​支持的模型和定价
- ​如何实现 Prompt 缓存
  - ​构建 prompt
  - ​自动前缀检查
  - ​可被缓存的内容
  - ​缓存失效
  - ​缓存性能

**Examples:**

Example 1 (unknown):
```unknown
import anthropic

client = anthropic.Anthropic(
  base_url="https://api.minimaxi.com/anthropic",
  api_key="<your api key>"  # 替换为您的 MiniMax API Key
)

response = client.messages.create(
    model="MiniMax-M2",
    max_tokens=1024,
    system=[
      {
        "type": "text",
        "text": "You are an AI assistant tasked with analyzing literary works. Your goal is to provide insightful commentary on themes, characters, and writing style.\n",
      },
      {
        "type": "text",
        "text": "<the entire contents of 'Pride and Prejudice'>",
        "cache_control": {"type": "ephemeral"}
      }
    ],
    messages=[{"role": "user", "content": "Analyze the major themes in 'Pride and Prejudice'."}],
)
print(response.usage.model_dump_json())

# 使用相同的缓存内容再次调用
# 只需要更改用户消息
response = client.messages.create(.....)
print(response.usage.model_dump_json())
```

Example 2 (unknown):
```unknown
{"cache_creation_input_tokens":188086,"cache_read_input_tokens":0,"input_tokens":21,"output_tokens":393}
{"cache_creation_input_tokens":0,"cache_read_input_tokens":188086,"input_tokens":21,"output_tokens":393}
```

Example 3 (unknown):
```unknown
total_input_tokens = cache_read_input_tokens + cache_creation_input_tokens + input_tokens
```

Example 4 (unknown):
```unknown
import anthropic
client = anthropic.Anthropic()

response = client.messages.create(
    model="MiniMax-M2",
    max_tokens=1024,
    system=[
        {
            "type": "text",
            "text": "You are an AI assistant tasked with analyzing legal documents."
        },
        {
            "type": "text",
            "text": "Here is the full text of a complex legal agreement: [Insert full text of a 50-page legal agreement here]",
            "cache_control": {"type": "ephemeral"}
        }
    ],
    messages=[
        {
            "role": "user",
            "content": "What are the key terms and conditions in this agreement?"
        }
    ]
)
print(response.model_dump_json())
```

---

## OpenAI API 兼容

**URL:** https://platform.minimaxi.com/docs/api-reference/text-openai-api

**Contents:**
- ​快速开始
  - ​1. 安装 OpenAI SDK
  - ​2. 配置环境变量
  - ​3. 调用 API
  - ​4. 特别注意
- ​支持的模型
- ​示例代码
  - ​流式响应
  - ​工具调用（Tool Use）和 Interleaved Thinking
- M2 工具使用 & Interleaved Thinking

**Examples:**

Example 1 (unknown):
```unknown
pip install openai
```

Example 2 (unknown):
```unknown
export OPENAI_BASE_URL=https://api.minimaxi.com/v1
export OPENAI_API_KEY=${YOUR_API_KEY}
```

Example 3 (python):
```python
from openai import OpenAI

client = OpenAI()

response = client.chat.completions.create(
    model="MiniMax-M2",
    messages=[
        {"role": "system", "content": "You are a helpful assistant."},
        {"role": "user", "content": "Hi, how are you?"},
    ],
    # 设置 reasoning_split=True 将思考内容分离到 reasoning_details 字段
    extra_body={"reasoning_split": True},
)

print(f"Thinking:\n{response.choices[0].message.reasoning_details[0]['text']}\n")
print(f"Text:\n{response.choices[0].message.content}\n")
```

Example 4 (python):
```python
from openai import OpenAI

client = OpenAI()

print("Starting stream response...\n")
print("=" * 60)
print("Thinking Process:")
print("=" * 60)

stream = client.chat.completions.create(
    model="MiniMax-M2",
    messages=[
        {"role": "system", "content": "You are a helpful assistant."},
        {"role": "user", "content": "Hi, how are you?"},
    ],
    # 设置 reasoning_split=True 将思考内容分离到 reasoning_details 字段
    extra_body={"reasoning_split": True},
    stream=True,
)

reasoning_buffer = ""
text_buffer = ""

for chunk in stream:
    if (
        hasattr(chunk.choices[0].delta, "reasoning_details")
        and chunk.choices[0].delta.reasoning_details
    ):
        for detail in chunk.choices[0].delta.reasoning_details:
            if "text" in detail:
                reasoning_text = detail["text"]
                new_reasoning = reasoning_text[len(reasoning_buffer) :]
                if new_reasoning:
                    print(new_reasoning, end="", flush=True)
                    reasoning_buffer = reasoning_text

    if chunk.choices[0].delta.content:
        content_text = chunk.choices[0].delta.content
        new_text = content_text[len(text_buffer) :] if text_buffer else content_text
        if new_text:
            print(new_text, end="", flush=True)
            text_buffer = content_text

print("\n" + "=" * 60)
print("Response Content:")
print("=" * 60)
print(f"{text_buffer}\n")
```

---

## M2 工具使用 & Interleaved Thinking

**URL:** https://platform.minimaxi.com/docs/api-reference

**Contents:**
- M2 工具使用 & Interleaved Thinking

---

## 错误码查询

**URL:** https://platform.minimaxi.com/docs/api-reference/errorcode

---

## 文生视频生成任务

**URL:** https://platform.minimaxi.com/docs/api-reference/video-generation-t2v

---

## 文本合成

**URL:** https://platform.minimaxi.com/docs/api-reference/text-post

---

## 文件上传

**URL:** https://platform.minimaxi.com/docs/api-reference/file-management-upload

---

## 文生图

**URL:** https://platform.minimaxi.com/docs/api-reference/image-generation-t2i

---

## 上传示例音频

**URL:** https://platform.minimaxi.com/docs/api-reference/voice-cloning-uploadprompt

---

## 同步语音合成（T2A）

**URL:** https://platform.minimaxi.com/docs/api-reference/speech-t2a-intro

**Contents:**
- ​支持模型
- ​接口说明
- ​支持语言
- ​语音调试台
- 语音调试台
- ​官方 MCP

---

## 在 AI 编程工具中使用 M2

**URL:** https://platform.minimaxi.com/docs/api-reference/text-ai-coding-refer

**Contents:**
- 在 AI 编程工具里使用 MiniMax-M2

---

## 查询可用音色ID

**URL:** https://platform.minimaxi.com/docs/api-reference/voice-management-get

---

## 图生视频任务

**URL:** https://platform.minimaxi.com/docs/api-reference/video-generation-i2v

---

## 文本生成

**URL:** https://platform.minimaxi.com/docs/api-reference/text-intro

**Contents:**
- ​支持模型
  - ​注意事项
- ​推荐阅读
- Anthropic API 兼容（推荐）
- OpenAI API 兼容
- 在 AI 编程工具里使用 MiniMax-M2
- M2 工具使用 & Interleaved Thinking

---
