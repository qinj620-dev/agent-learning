# 知识库助手 Docker 部署：把代码 + Python + 依赖打成一个镜像，哪台机器都能跑
FROM python:3.12-slim

WORKDIR /app

# 先只拷依赖清单再装：清单没变时，build 直接复用已装好的依赖层，不用每次重装
COPY requirements.txt .
# 代理只在装包这一步用（build 参数，不进镜像；不用代理时不传这个参数就行）
ARG https_proxy
ARG http_proxy
RUN pip install --no-cache-dir -r requirements.txt

# 再拷代码（.dockerignore 会挡掉 .git、__pycache__、memory.db 这些不该进镜像的东西）
COPY . .

# 容器里走 FastAPI + uvicorn 路径（跟 Render 一样）：PORT 定死 7860
ENV PORT=7860
EXPOSE 7860

CMD ["python", "app.py"]
