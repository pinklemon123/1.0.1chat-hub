import 'package:flutter/material.dart';

import '../models/event_model.dart';

class MockEvents {
  static const events = [
    CampusEvent(
      title: '蓝桥杯',
      deadline: '报名截止：5月24日',
      status: '组队中',
      teamCount: 18,
      tags: ['算法', '软件', '电子通讯'],
      summary: '适合算法、嵌入式、软件开发方向同学，当前主要缺刷题搭子和项目展示。',
      icon: Icons.emoji_events_outlined,
    ),
    CampusEvent(
      title: '数学建模',
      deadline: '报名截止：6月2日',
      status: '高热度',
      teamCount: 26,
      tags: ['建模', '数据分析', '论文'],
      summary: '建模、编程、论文写作三类角色需求集中，适合跨学院组队。',
      icon: Icons.query_stats_outlined,
    ),
    CampusEvent(
      title: '挑战杯',
      deadline: '材料提交：6月12日',
      status: '材料互助',
      teamCount: 12,
      tags: ['项目书', 'PPT', '路演'],
      summary: '更适合已有项目的团队找文案、视觉和答辩表达支持。',
      icon: Icons.campaign_outlined,
    ),
    CampusEvent(
      title: 'AI 应用赛',
      deadline: '招募开放中',
      status: '新赛事',
      teamCount: 9,
      tags: ['AI', '产品原型', '前后端'],
      summary: '围绕校园场景做 AI 应用，适合产品、算法、前后端混合组队。',
      icon: Icons.auto_awesome_outlined,
    ),
  ];
}
