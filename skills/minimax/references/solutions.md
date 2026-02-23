# Minimax - Solutions

**Pages:** 13

---

## AI播客自动生成

**URL:** https://platform.minimaxi.com/docs/solutions/aipodcast

**Contents:**
  - ​超拟人语音合成与个性化音色克隆
  - ​AI智能内容创作与播客脚本生成
  - ​AI自动封面设计
  - ​极速生成，实时预览
  - ​典型应用场景
  - ​快速体验 :点击进入
  - ​项目源码

---

## 心情音乐生成APP

**URL:** https://platform.minimaxi.com/docs/solutions/moodmusic

**Contents:**
  - ​智能心情理解与音乐风格生成
  - ​结构化歌词智能创作
  - ​未来更多玩法
  - ​项目源码
  - ​体验链接：点击进入

---

## 智能外呼自动化

**URL:** https://platform.minimaxi.com/docs/solutions/outboundbot

**Contents:**
- ​行业痛点
- 人力成本高
- 服务质量不一致
- 扩展性差
- 个性化不足
- ​核心目标
- 保证话术一致性
- 实现动态脚本生成
- 提升运营效率
- ​解决方案

**Examples:**

Example 1 (python):
```python
import requests
import json
import subprocess
from typing import Iterator
from datetime import datetime
import logging

# 日志配置
logging.basicConfig(level=logging.INFO, format='[%(asctime)s] - [%(levelname)s]  %(message)s')

# 用于流式播放音频，需下载mpv播放器（适用 Linux/mac 系统）
mpv_command = ["mpv", "--no-cache", "--no-terminal", "--", "fd://0"]
mpv_process = subprocess.Popen(
    mpv_command,
    stdin=subprocess.PIPE,
    stdout=subprocess.DEVNULL,
    stderr=subprocess.DEVNULL,
)

token = '输入你在minimax开发者平台获取的token，前往 https://platform.minimaxi.com/user-center/basic-information/interface-key 获取'

def ccv2_audio_stream(text) -> Iterator[bytes] :
    payload = {
    "model": "MiniMax-Text-01",
    "messages": [
        {
        "role": "system",
        "name": "MM智能助理",
        "content": "MM智能助理是一款智能小助手"
        },
        {
        "role": "user",
        "name": "用户",
        "content": text
        },
    ],
    "stream": True,
    "tools": [
        {"type":"web_search"}
    ],
    "tool_choice": "auto",
    "max_tokens": 1024,
    "stream_options": { # 开启语音输出
        "speech_output": True
    },
    "voice_setting":{
        "model":"speech-2.6-turbo",
        "voice_id":"female-tianmei"
    }
    }
    headers = {
    'Content-Type': 'application/json',
    'Authorization': f'Bearer {token}',
    }

    logging.info(f"【文本输入】{text}")

    response = requests.post("http://api.minimaxi.com/v1/chat/completions", headers=headers, json=payload, stream=True)

    logging.info(f"Get response, trace-id: {response.headers.get('Trace-Id')}")
    i = 0
    for line in response.iter_lines(decode_unicode=True):
        if not line.startswith("data:"):
            continue
        i+=1
        logging.debug(f"[sse] data chunck-{i}")
        resp = json.loads(line.strip("data:"))
        if resp.get("choices") and resp["choices"][0].get("delta"):
            delta = resp["choices"][0]["delta"]
            if delta.get("role") == "assistant": # AI 助手回复
                if delta.get("content"):  logging.info(f"【文本输出】 {delta['content']}")
                if delta.get("audio_content") and delta["audio_content"] != "": yield delta["audio_content"]
                if delta.get("tool_calls") : logging.info(f"【搜索中】...")


# 流式播放音频并保存到本地
def audio_play(audio_stream: Iterator[bytes]) :
    audio = b""
    for chunk in audio_stream:
        if chunk is not None and chunk != '\n':
            decoded_hex = bytes.fromhex(chunk)
            mpv_process.stdin.write(decoded_hex)  # type: ignore
            mpv_process.stdin.flush()
            audio += decoded_hex

    if not audio:
        return

    now = datetime.now().strftime('%Y%m%d-%H%M%S')
    file_name = f'ccv2_audio_{now}.mp3'
    with open(file_name, 'wb') as file:
        file.write(audio)
    logging.info(f"音频文件保存成功: {file_name}")

if __name__ == '__main__':
    audio_play(ccv2_audio_stream("请介绍自己"))
```

---

## 数字人·短视频·短剧

**URL:** https://platform.minimaxi.com/docs/solutions/short-video

**Contents:**
- ​解决方案
  - ​文案创作与翻译
  - ​声音复刻与配音
  - ​多角色语音塑造 ​
- ​业务价值
- 显著降低成本
- 统一风格
- 快速上线
- 国际化触达
- ​核心 API 能力

**Examples:**

Example 1 (unknown):
```unknown
import json

import requests

group_id = "your group id"
api_key = "your api key"

#复刻音频上传
url = f'https://api.minimaxi.com/v1/files/upload?GroupId={group_id}'
headers1 = {
    'authority': 'api.minimaxi.com',
    'Authorization': f'Bearer {api_key}'
}

data = {
    'purpose': 'voice_clone'
}

files = {
    'file': open('output.mp3', 'rb')
}
response = requests.post(url, headers=headers1, data=data, files=files)
file_id = response.json().get("file").get("file_id")
print(file_id)

#示例音频上传
url = f'https://api.minimaxi.com/v1/files/upload?GroupId={group_id}'
headers1 = {
    'authority': 'api.minimaxi.com',
    'Authorization': f'Bearer {api_key}'
}

data = {
    'purpose': 'prompt_audio'
}

files = {
    'file': open('prompt.mp3', 'rb')
}
response = requests.post(url, headers=headers1, data=data, files=files)
prompt_file_id = response.json().get("file").get("file_id")
print(prompt_file_id)


#音频复刻
url = f'https://api.minimaxi.com/v1/voice_clone?GroupId={group_id}'
payload2 = json.dumps({
  "file_id": file_id,
  "voice_id": "test1234"
})
headers2 = {
  'Authorization': f'Bearer {api_key}',
  'content-type': 'application/json'
}
response = requests.request("POST", url, headers=headers2, data=payload2)
print(response.text)
```

Example 2 (unknown):
```unknown
import requests

api_key = "请填写您的api_key"

url = "https://api.minimaxi.com/v1/chat/completions"
headers = {
    "Authorization": f"Bearer {api_key}",
    "Content-Type": "application/json"
}

# 输入中文文本
chinese_text = input("请输入中文短剧文案：")

payload = {
    "model": "MiniMax-M1",
    "messages": [
        {
            "role": "system",
            "name": "Translator",
            "content": "你是一个擅长翻译的编剧。请将用户输入的中文翻译为英文，保持口语化、贴近短剧对白氛围，不能直译，要自然顺畅。"
        },
        {
            "role": "user",
            "name": "用户",
            "content": chinese_text
        }
    ]
}

response = requests.post(url, headers=headers, json=payload)

print("状态码:", response.status_code)
print("返回结果:")
print(response.text)
```

Example 3 (unknown):
```unknown
import requests
import json

group_id = "请填写您的group_id"
api_key = "请填写您的api_key"

url = f"https://api.minimaxi.com/v1/t2a_v2?GroupId={group_id}"

payload = json.dumps({
  "model":"speech-2.6-hd",
  "text":"真正的危险不是计算机开始像人一样思考，而是人开始像计算机一样思考。计算机只是可以帮我们处理一些简单事务。",
  "stream":False,
  "voice_setting":{
    "voice_id":"male-qn-qingse",
    "speed":1,
    "vol":1,
    "pitch":0,
    "emotion":"happy"
  },
  "pronunciation_dict":{
    "tone":[
        "处理/(chu3)(li3)", "危险/dangerous"
    ]
  },
  "audio_setting":{
    "sample_rate":32000,
    "bitrate":128000,
    "format":"mp3",
    "channel":1
  }
})
headers = {
  'Authorization': f'Bearer {api_key}',
  'Content-Type': 'application/json'
}

response = requests.request("POST", url, stream=True, headers=headers, data=payload)
parsed_json = json.loads(response.text)

# 获取audio字段的值
audio_value = bytes.fromhex(parsed_json['data']['audio'])
with open('output.mp3', 'wb') as f:
    f.write(audio_value)
```

---

## 智能表盘设计agent

**URL:** https://platform.minimaxi.com/docs/solutions/watchface-agent

**Contents:**
  - ​项目功能
  - ​项目源码：
  - ​在线体验：点击进入

---

## AI狼人杀游戏demo

**URL:** https://platform.minimaxi.com/docs/solutions/werewolf

**Contents:**
  - ​M2 交错式思维链 × 狼人杀心理博弈
  - ​多人物性格+角色+声音打造的沉浸感
  - ​未来更多玩法探索
  - ​项目源码
  - ​体验链接: 点击进入

---

## AI配音翻译自动化

**URL:** https://platform.minimaxi.com/docs/solutions/dubbing

**Contents:**
  - ​丰富音色库与高拟真语音克隆
  - ​专业翻译词汇管理与长度优化控制
  - ​TTS智能时间戳对齐
  - ​AI智能说话人识别
  - ​体验链接: 点击进入
  - ​项目源码

---

## 一键式AI有声书工坊

**URL:** https://platform.minimaxi.com/docs/solutions/audiobook

**Contents:**
- ​行业痛点
- 高昂的制作成本与周期
- 情感表达平淡，千篇一律
- 上下文割裂，叙事不连贯
- 内容更新缓慢，覆盖率低
- 音色单调，角色区分难
- ​核心目标
- 确保情感与语境的高度一致性
- 实现丰富且可定制的多角色演播
- 极致提升有声内容的生产效率

**Examples:**

Example 1 (unknown):
```unknown
import requests
import json

# ========== 配置 ==========
group_id = "{Groupid}"
api_key = "{API KEY}"
file_path = "your_file_path"# 使用的文件地址

# ========== Step 1: 上传文件 ==========
upload_url = f"https://api.minimaxi.com/v1/files/upload?GroupId={group_id}"

payload = {'purpose': 't2a_async_input'}
files = [
    ('file', (file_path.split("/")[-1], open(file_path, 'rb'), 'application/zip'))
]
headers = {
    'Authorization': f'Bearer {api_key}',
}

response = requests.post(upload_url, headers=headers, data=payload, files=files)
print("Upload Response:", response.text)

# 解析 file_id
try:
    file_id = response.json().get("file", {}).get("id")
except Exception:
    file_id = None

if not file_id:
    raise ValueError("❌ 文件上传失败，无法获取 file_id")

# ========== Step 2: 调用 T2A 异步接口 ==========
t2a_url = f"https://api.minimaxi.com/v1/t2a_async_v2?GroupId={group_id}"

payload = json.dumps({
  "model": "speech-2.6-hd",
  "text_file_id": file_id,   # 使用上传接口获得的 file_id
  "language_boost": "auto",
  "voice_setting": {
    "voice_id": "audiobook_male_1",
    "speed": 1,
    "vol": 10,
    "pitch": 1
  },
  "pronunciation_dict": {
    "tone": [
      "草地/(cao3)(di1)"
    ]
  },
  "audio_setting": {
    "audio_sample_rate": 32000,
    "bitrate": 128000,
    "format": "mp3",
    "channel": 2
  }
})
headers = {
    'Authorization': f'Bearer {api_key}',
    'Content-Type': 'application/json'
}

response = requests.post(t2a_url, headers=headers, data=payload)
print("T2A Response:", response.text)
```

---

## 智能硬件对话方案

**URL:** https://platform.minimaxi.com/docs/solutions/smart_device_xiaozhi

**Contents:**
  - ​超拟人音色，打造个性化对话体验
  - ​兼容小智 ESP32 硬件开发板
  - ​陪伴对话硬件开发的最佳实践
  - ​立即体验：点击进入
  - ​项目源码

---

## 同传翻译

**URL:** https://platform.minimaxi.com/docs/solutions/simultaneous_interpretation

**Contents:**
  - ​超精准多语言识别与智能翻译
  - ​超拟人语音合成与多音色选择
  - ​极速响应，实时传译
  - ​典型应用场景
  - ​快速体验: 点击进入
  - ​项目源码

---

## AI配音翻译自动化

**URL:** https://platform.minimaxi.com/docs/solutions

**Contents:**
  - ​丰富音色库与高拟真语音克隆
  - ​专业翻译词汇管理与长度优化控制
  - ​TTS智能时间戳对齐
  - ​AI智能说话人识别
  - ​体验链接: 点击进入
  - ​项目源码

---

## 音乐生成创意玩法

**URL:** https://platform.minimaxi.com/docs/solutions/music

**Contents:**
- ​解决方案
  - ​咪咕彩铃玩法
  - ​小红书玩法
- ​使用示例

**Examples:**

Example 1 (unknown):
```unknown
{
  "voice_id": "xxxx",
  "instrumental_id": "yyyy",
  "lyrics": "这里是一段歌词文本",
  "output_format": "mp3"
}
```

Example 2 (unknown):
```unknown
{
"reference_instrumental": "zzzz",
"output_format": "mp3"
}
```

Example 3 (unknown):
```unknown
{
  "voice_gender": "female",
  "voice_age": "young",
  "voice_description": "甜美、清亮",
  "instrumental_id": "yyyy",
  "lyrics": "这里是一段歌词文本"
}
```

---

## 拍照识图互动学习

**URL:** https://platform.minimaxi.com/docs/solutions/learning

**Contents:**
- ​解决方案
- ​业务价值
- 沉浸式学习
- 多语言启蒙
- 自适应内容
- 延展性强
- ​核心 API 能力
- ​使用示例

**Examples:**

Example 1 (python):
```python
import base64
import requests
import json

group_id = "请填写您的group_id"
api_key = "请填写您的_api_key"

# 1. 上传图片并识别
def recognize_image(image_path):
    with open(image_path, "rb") as img_file:
        img_base64 = base64.b64encode(img_file.read()).decode("utf-8")

    url = f"https://api.minimaxi.com/v1/chat/completions"
    headers = {
        "Authorization": f"Bearer {api_key}",
        "Content-Type": "application/json"
    }
    payload = {
        "model": "MiniMax-Text-01",
        "messages": [
            {
                "role": "system",
                "content": (
                    "你是一个专门为小朋友讲解的智能老师。\n"
                    "你的任务是：识别图片中的物体，并用简单有趣的方式做解释。\n"
                    "回答必须同时包含中文和英文。\n"
                    "中文要温柔、亲切；英文要简短、易懂。\n"
                    "比如：'这是一个苹果，它是一种甜甜的水果。'\n"
                    "英文：'This is an apple. It is a sweet fruit.'"
                )
            },
            {
                "role": "user",
                "content": f"请识别并讲解这个图片: [图片base64:{img_base64}]"
            }
        ]
    }

    response = requests.post(url, headers=headers, data=json.dumps(payload))
    result = response.json()
    text_output = result["choices"][0]["message"]["content"]
    return text_output
```

Example 2 (python):
```python
def text_to_speech(text, output_file="output.mp3"):
  url = f"https://api.minimaxi.com/v1/t2a_v2?GroupId={group_id}"
  payload = json.dumps({
      "model": "speech-2.5-hd-preview",
      "text": text,
      "stream": False,
      "voice_setting": {
          "voice_id": "male-qn-qingse",
          "speed": 1,
          "vol": 1,
          "pitch": 0,
          "emotion": "happy"
      },
      "audio_setting": {
          "sample_rate": 32000,
          "bitrate": 128000,
          "format": "mp3",
          "channel": 1
      }
  })
  headers = {
      "Authorization": f"Bearer {api_key}",
      "Content-Type": "application/json"
  }
  response = requests.post(url, headers=headers, data=payload)
  parsed_json = response.json()
  audio_value = bytes.fromhex(parsed_json["data"]["audio"])
  with open(output_file, "wb") as f:
      f.write(audio_value)
  print(f"语音已保存为 {output_file}")

# ==== Demo运行 ====
if __name__ == "__main__":
  explain_text = recognize_image("test.jpg")  # 输入图片
  print("识别讲解结果：\n", explain_text)

  text_to_speech(explain_text, "output.mp3")
```

---
