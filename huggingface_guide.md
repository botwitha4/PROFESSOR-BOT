# Hugging Face Deployment Guide (No Credit Card)

Follow these steps to deploy your bot on **Hugging Face Spaces**. This method does not require a credit card.

## 1. Prepare Your GitHub Repository
1. Commit and push the latest changes (updated `bot.py` and `Dockerfile` for port `7860`).
2. Make sure your repository is **Private** if you want to keep your code private (Hugging Face can connect to private repos too).

## 2. Create a New Space
1. Go to [Hugging Face Spaces](https://huggingface.co/new-space).
2. **Space Name**: Give it a name (e.g., `professor-bot`).
3. **Select the Space SDK**: Choose **Docker**.
4. **Choose a Template**: Select **Blank**.
5. **Space Hardware**: Choose **CPU basic - 2 vCPU - 16 GB - Free**.
6. **Public/Private**: Select **Private** (recommended to hide your bot).
7. Click **Create Space**.

## 3. Configuration (Secrets)
Hugging Face doesn't use standard environment variables for secret keys. You must add them as **Secrets**:
1. In your new Space, go to the **Settings** tab.
2. Scroll down to **Variables and secrets**.
3. Under **New secret**, add the following keys one by one:

| Secret Name | Value |
| :--- | :--- |
| `API_ID` | Your API ID |
| `API_HASH` | Your API HASH |
| `BOT_TOKEN` | Your Telegram Bot Token |
| `DATABASE_URL` | Your MongoDB Connection String |
| `DATABASE_NAME` | Your MongoDB Database Name |
| `ADMINS` | Your Telegram User ID |
| `LOG_CHANNEL` | ID of the channel for logs |
| `CHANNELS` | Channel IDs |
| `WEBHOOK` | `True` |
| `UPDATES_CHANNEL` | Username of your Updates Channel (without @) |
| `DEV_NAME` | Your name/brand to show as Developer |
| `DEV_LINK` | Link to your Telegram profile or channel |

## 4. Connect Your Code
1. In the Space dashboard (App or Files tab), you will see options to upload files.
2. The easiest way is to connect your GitHub repo:
   - Go to **Settings** -> **Gated access** (Skip this) -> **Github Repository**.
   - Alternatively, just upload the files manually using the **Files and versions** tab. Click **Add file** -> **Upload files** and drag everything from your folder.

## 5. Deployment
1. Once files are reality/uploaded, Hugging Face will automatically start "Building".
2. You can see the progress in the **Logs** tab.
3. Once the build is finished, your bot will be running!

---

**Note:** Hugging Face Spaces generally stay awake if they are being used. If the bot stops responding after a long time, you can just visit the Space URL once to wake it up.
