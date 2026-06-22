docker run --runtime nvidia --gpus all `
  -e VLLM_USE_V1=0 `
  -v "\modelscope\hub\models:/models" `
  -p 8000:8000 `
  --ipc=host `
  vllm/vllm-openai:v0.8.5 `
  --model /models/Qwen/Qwen3-4B-Instruct-2507 `
  --served-model-name qwen3 `
  --host 0.0.0.0 `
  --port 8000 `
  --trust-remote-code `
  --enable-auto-tool-choice `
  --tool-call-parser hermes `
  --gpu-memory-utilization 0.85