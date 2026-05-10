# 镜湖-hub 后端接口文档草案

## 1. 基础约定

- Base URL：`https://api.jinghu-hub.example.com/api/v1`
- 鉴权：CAS 登录后，后端签发 `accessToken` 和 `refreshToken`
- Header：`Authorization: Bearer <accessToken>`
- 时间格式：ISO 8601，例如 `2026-05-09T12:30:00+09:00`
- 通用分页参数：`page`、`pageSize`

通用响应：

```json
{
  "code": 0,
  "message": "ok",
  "data": {}
}
```

## 2. 认证与用户

### POST `/auth/cas/login`

CAS 票据换取本系统 Token。

```json
{
  "ticket": "ST-xxxx",
  "service": "jinghu-hub://cas-callback"
}
```

返回：

```json
{
  "accessToken": "jwt",
  "refreshToken": "jwt",
  "isFirstLogin": true,
  "user": {
    "id": "u_001",
    "studentNo": "2024300916",
    "name": "林镜"
  }
}
```

### POST `/auth/refresh`

刷新访问令牌。

### POST `/auth/logout`

退出登录，失效当前 refresh token。

### GET `/users/me`

获取当前用户档案。

### PATCH `/users/me`

更新方向、简介、可加入状态、联系开放规则。

```json
{
  "direction": "理学类/软件",
  "bio": "关注 Flutter 和 AI 应用",
  "joinStatus": "LOOKING",
  "contactPolicy": "REQUEST_REQUIRED"
}
```

### PUT `/users/me/tags`

保存技能标签、竞赛经历。

```json
{
  "skills": ["Flutter", "Python", "UI设计"],
  "competitions": ["蓝桥杯", "数学建模国赛"]
}
```

### GET `/users/{userId}`

查看用户主页，包含基础信息、技能、项目展示、发帖摘要。

## 3. 标签与分类

### GET `/taxonomies`

获取一级分类、二级板块、技能标签。

```json
{
  "categories": [
    {
      "name": "理学类",
      "boards": ["数学", "软件", "电子通信", "生物"]
    }
  ],
  "skills": ["Flutter", "Vue", "React", "Python", "AI", "UI设计"]
}
```

### POST `/admin/taxonomies`

后续后台接口：管理员新增或调整分类、板块和标签。

## 4. 帖子与论坛流

### GET `/posts`

帖子流。

查询参数：

- `category`：一级分类，可选
- `board`：二级板块，可选
- `type`：`TECH`、`TEAM_UP`、`EVENT`
- `sort`：`latest`、`hot`
- `keyword`：搜索关键词
- `page`、`pageSize`

### POST `/posts`

发布技术帖、组队帖、赛事帖。

```json
{
  "title": "AI 数学建模比赛招募 Flutter + UI 队友",
  "content": "已有 Python 建模同学，需要移动端展示和交互设计。",
  "category": "理学类",
  "board": "软件",
  "type": "TEAM_UP",
  "tags": ["数学建模", "Flutter", "UI设计"],
  "requiredSkills": ["Flutter", "UI设计"],
  "openSlots": 2
}
```

### GET `/posts/{postId}`

帖子详情，包含作者、状态、推荐队友入口信息。

### PATCH `/posts/{postId}`

编辑帖子。

### DELETE `/posts/{postId}`

删除自己的帖子；管理员删除走后台权限。

### POST `/posts/{postId}/close`

把组队状态改成已满队、暂不组队或长期维护。

### POST `/posts/{postId}/comments`

后续增加：帖子评论或回复。

## 5. 匹配推荐

### GET `/posts/{postId}/recommendations`

根据帖子所需技能推荐潜在队友。MVP 可先用规则或余弦相似度。

```json
{
  "items": [
    {
      "userId": "u_002",
      "name": "陈舟",
      "score": 92,
      "reason": "Flutter、UI设计与数模标签重合",
      "matchedSkills": ["Flutter", "UI设计"]
    }
  ]
}
```

### GET `/users/me/recommended-posts`

后续增加：根据个人技能推荐可加入项目或赛事队伍。

## 6. 项目 / 技术展示

### GET `/users/{userId}/projects`

查看某个用户的项目展示。

### POST `/users/me/projects`

新增项目卡片。

```json
{
  "title": "镜湖-hub 协作社区",
  "summary": "校园技术协同与赛事组队平台。",
  "tags": ["Flutter", "FastAPI", "PostgreSQL"],
  "status": "RECRUITING",
  "githubUrl": "https://github.com/example/jinghu-hub",
  "demoUrl": "https://demo.example.com",
  "imageUrl": "https://cdn.example.com/project.png",
  "neededSkills": ["后端", "UI打磨"]
}
```

### PATCH `/users/me/projects/{projectId}`

编辑项目卡片。

### DELETE `/users/me/projects/{projectId}`

删除项目卡片。

### POST `/projects/{projectId}/apply`

后续增加：从项目卡片直接申请加入项目。

## 7. 联系申请与简化私聊

### POST `/contact-requests`

申请联系某人。MVP 先走“申请 -> 同意 -> 开放联系方式”。

```json
{
  "targetUserId": "u_002",
  "postId": "p_001",
  "message": "我会 Flutter 和 UI，想加入你的数模队伍。"
}
```

### GET `/contact-requests`

查看我发起或收到的联系申请。

查询参数：`direction=sent|received`、`status=PENDING|ACCEPTED|REJECTED`

### POST `/contact-requests/{requestId}/accept`

同意联系申请，返回被开放的联系方式。

### POST `/contact-requests/{requestId}/reject`

拒绝联系申请。

### GET `/contacts/{userId}`

双方已同意后获取联系方式。

### GET `/conversations`

后续增加：站内简化消息会话列表。

### POST `/conversations/{conversationId}/messages`

后续增加：发送站内消息。

## 8. 通知

### GET `/notifications`

通知列表，包含联系申请、回复、匹配推荐、系统公告。

### POST `/notifications/{notificationId}/read`

标记单条已读。

### POST `/notifications/read-all`

全部标记已读。

## 9. 文件上传

### POST `/uploads`

上传项目截图、头像等图片。建议后端返回 CDN URL。

请求：`multipart/form-data`

```json
{
  "url": "https://cdn.example.com/uploads/xxx.png"
}
```

## 10. 管理后台

### GET `/admin/posts`

管理员查看帖子列表，支持审核状态、举报状态筛选。

### POST `/admin/posts/{postId}/approve`

审核通过。

### POST `/admin/posts/{postId}/reject`

审核拒绝。

### DELETE `/admin/posts/{postId}`

管理员删帖。

### GET `/admin/reports`

举报列表。

### POST `/admin/users/{userId}/ban`

封禁用户。

### POST `/admin/users/{userId}/unban`

解封用户。

### POST `/admin/announcements`

推送校园公告或系统通知。

## 11. 后续可加接口

- `GET /events`：赛事日历。
- `POST /events`：管理员发布赛事。
- `GET /stats/overview`：平台数据看板。
- `GET /search`：统一搜索用户、帖子、项目。
- `POST /reports`：用户举报帖子或用户。
- `GET /audit-logs`：后台操作审计。
