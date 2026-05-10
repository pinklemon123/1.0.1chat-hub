import '../models/hub_models.dart';

class MockData {
  static const users = [
    HubUser(
      id: 'u_001',
      name: '镜湖夜航',
      realName: '林镜',
      schoolId: '2024300916',
      college: '软件学院',
      direction: '理学类 / 软件',
      intro: '软件学院 林镜，2024级，本科在读',
      bio: '偏移动端与产品原型，喜欢把校园里的组队流程做得更清楚。',
      contact: '微信：Jinghu0916；邮箱：linjing@example.edu.cn',
      skills: ['移动端', '界面设计', '接口联调', '活动报名', '需求整理'],
      status: '正在找队伍',
      projects: [
        PortfolioProject(
          title: '镜湖-hub 协作社区',
          summary: '校园技术协同与赛事组队平台，支持发帖、找队友、项目展示和联系申请。',
          tags: ['移动端', '后端接口', '校园协作'],
          status: '招募成员',
          links: ['项目截图', 'Demo'],
          needs: ['后端', '视觉打磨'],
        ),
        PortfolioProject(
          title: '活动报名界面原型',
          summary: '给学院活动做过报名、审核、通知页面原型，重点处理移动端信息层级。',
          tags: ['界面设计', '表单', '通知'],
          status: '已完成',
          links: ['作品图'],
          needs: [],
        ),
      ],
    ),
    HubUser(
      id: 'u_002',
      name: '陈舟',
      realName: '陈舟',
      schoolId: '2023210712',
      college: '数学科学学院',
      direction: '理学类 / 数学与大数据',
      intro: '数学科学学院 陈舟，2023级，数模方向',
      bio: '做过数模训练和数据清洗，正在找会展示端和交互的队友。',
      contact: 'QQ：248800112；邮箱：chenzhou@example.edu.cn',
      skills: ['数学建模', '数据分析', '论文撰写', '可视化'],
      status: '可以联系',
      projects: [
        PortfolioProject(
          title: '校园能耗预测模型',
          summary: '基于历史用电数据做趋势预测，输出竞赛论文和可视化图表。',
          tags: ['数学建模', '数据分析', '可视化'],
          status: '开发中',
          links: ['论文摘要'],
          needs: ['界面展示'],
        ),
      ],
    ),
    HubUser(
      id: 'u_003',
      name: '苏沅',
      realName: '苏沅',
      schoolId: '2022331208',
      college: '文学院',
      direction: '文学类 / 文学',
      intro: '文学院 苏沅，2022级，偏策划表达',
      bio: '擅长文案结构、展示汇报和答辩材料整理。',
      contact: '微信：suyuan-write；自定义：晚上 8 点后方便沟通',
      skills: ['文案', '策划', '汇报表达', '材料整理'],
      status: '正在找队伍',
      projects: [
        PortfolioProject(
          title: '挑战杯汇报材料优化',
          summary: '负责项目书结构、路演稿和答辩 PPT 的表达优化。',
          tags: ['文案', 'PPT', '演讲'],
          status: '长期维护',
          links: ['样稿'],
          needs: ['数据支持'],
        ),
      ],
    ),
  ];

  static HubUser get currentUser => users.first;

  static HubUser userById(String id) {
    return users.firstWhere((user) => user.id == id, orElse: () => currentUser);
  }

  static const posts = [
    Post(
      id: 'p_001',
      title: 'AI 数学建模比赛招募展示端队友',
      type: '组队帖',
      authorId: 'u_002',
      author: '陈舟',
      category: '理学类',
      board: '数学与大数据',
      summary: '已有建模和数据分析同学，需要移动端展示和交互设计，一起冲蓝桥杯和数模。',
      imageLabel: '数模队伍招募海报',
      tags: ['组队', '数学建模', '界面设计', '可视化'],
      missingSkills: ['移动端', '界面设计'],
      openSlots: 2,
      heat: 128,
      status: '正在找队伍',
      createdAt: '12分钟前',
      comments: [
        PostComment(author: '镜湖夜航', content: '我可以先看看你们的数据展示需求。', time: '6分钟前'),
        PostComment(author: '苏沅', content: '如果后面需要答辩材料，也可以一起整理。', time: '3分钟前'),
      ],
    ),
    Post(
      id: 'p_002',
      title: '校园活动报名系统想找接口同学',
      type: '组队帖',
      authorId: 'u_001',
      author: '镜湖夜航',
      category: '理学类',
      board: '软件',
      summary: '前端原型已经完成，计划做报名、审核、通知和管理员导出。',
      imageLabel: '报名系统界面截图',
      tags: ['组队', '后端接口', '数据库', '校园工具'],
      missingSkills: ['后端接口', '数据库'],
      openSlots: 1,
      heat: 96,
      status: '可以联系',
      createdAt: '38分钟前',
      comments: [
        PostComment(author: '陈舟', content: '这个可以和赛事报名场景复用吗？', time: '20分钟前'),
      ],
    ),
    Post(
      id: 'p_003',
      title: '挑战杯文案和 PPT 视觉优化互助',
      type: '组队帖',
      authorId: 'u_003',
      author: '苏沅',
      category: '文学类',
      board: '文学',
      summary: '项目是校园低碳方向，需要会 PPT、演讲稿和视觉排版的同学一起优化材料。',
      imageLabel: '路演材料封面',
      tags: ['赛事', 'PPT', '文案', '挑战杯'],
      missingSkills: ['PPT', '演讲'],
      openSlots: 3,
      heat: 73,
      status: '正在找队伍',
      createdAt: '1小时前',
      comments: [],
    ),
    Post(
      id: 'p_004',
      title: '我的活动报名界面整理',
      type: '技术帖',
      authorId: 'u_001',
      author: '镜湖夜航',
      category: '理学类',
      board: '软件',
      summary: '把活动报名的首页、表单、通知和审核流程整理成一组界面卡片。',
      imageLabel: '界面作品长图',
      tags: ['技术帖', '界面设计', '表单'],
      missingSkills: [],
      openSlots: 0,
      heat: 64,
      status: '主页展示',
      createdAt: '昨天',
      comments: [
        PostComment(author: '苏沅', content: '这个信息层级比之前清楚很多。', time: '昨天'),
      ],
    ),
  ];

  static const notifications = [
    HubNotification(
      title: '陈舟申请联系你',
      body: '原因：你的主页展示了移动端和界面设计经验，适合他的数模招募帖。',
      type: '联系申请',
      time: '刚刚',
      unread: true,
    ),
    HubNotification(
      title: '你的帖子收到 3 个推荐队友',
      body: '系统根据技能标签和项目展示，推荐了 3 个相似度较高的同学。',
      type: '匹配推荐',
      time: '18分钟前',
      unread: true,
    ),
    HubNotification(
      title: '近期赛事提醒',
      body: '蓝桥杯校内组队专区已开放，可以发布组队帖。',
      type: '系统通知',
      time: '昨天',
      unread: false,
    ),
  ];

  static const candidates = [
    MatchCandidate(
      userId: 'u_002',
      name: '陈舟',
      reason: '数学建模、数据分析和展示需求与你的技能互补',
      skills: ['数学建模', '数据分析', '可视化'],
      score: 92,
    ),
    MatchCandidate(
      userId: 'u_003',
      name: '苏沅',
      reason: '擅长文案、PPT 和赛事材料整理',
      skills: ['文案', 'PPT', '演讲'],
      score: 78,
    ),
    MatchCandidate(
      userId: 'u_001',
      name: '镜湖夜航',
      reason: '移动端、界面设计和校园工具经验匹配',
      skills: ['移动端', '界面设计', '接口联调'],
      score: 86,
    ),
  ];

  static const spotlightItems = [
    Spotlight(
      title: '蓝桥杯校内组队开放',
      subtitle: '软件、电子通讯、数学与大数据方向正在集中招募',
      label: '近期赛事',
    ),
    Spotlight(
      title: '优秀团队：校园能耗预测',
      subtitle: '跨数学与软件方向协作，已完成模型和展示端',
      label: '优秀团队',
    ),
    Spotlight(
      title: '挑战杯材料互助周',
      subtitle: '文案、PPT、答辩表达方向可发布互助帖',
      label: '活动推广',
    ),
  ];

  static const chatMessages = [
    ChatMessage(
      sender: '陈舟',
      content: '你好，我看到你会做移动端界面，可以聊一下数模展示吗？',
      time: '19:20',
      mine: false,
    ),
    ChatMessage(
      sender: '我',
      content: '可以，你们现在主要缺图表展示还是完整 App？',
      time: '19:22',
      mine: true,
    ),
    ChatMessage(
      sender: '陈舟',
      content: '先需要一个能展示结果和队伍介绍的版本。',
      time: '19:24',
      mine: false,
    ),
  ];

  static const categoryTabs = ['全部', '理学类', '文学类'];
  static const feedTabs = ['最新', '热门', '组队', '赛事'];

  static const boards = {
    '文学类': ['教育与心理', '政治与历史', '马克思主义', '法学', '文学', '外语', '经济管理', '音乐与美术'],
    '理学类': ['数学与大数据', '物理', '化学', '生物', '电子通讯', '地理', '软件'],
  };

  static const skillPool = [
    '数学建模',
    '数据分析',
    '界面设计',
    '移动端',
    '后端接口',
    '数据库',
    '文案',
    'PPT',
    '演讲',
    '活动策划',
    '可视化',
    '材料整理',
  ];
}
