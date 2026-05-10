import '../models/team_group_model.dart';

class MockTeamGroups {
  static const groups = [
    TeamGroup(
      eventTitle: '蓝桥杯',
      name: '算法冲刺 A 队',
      summary: '每周三次训练，主攻省赛算法题。',
      missingRoles: ['算法'],
      currentCount: 2,
      maxCount: 4,
      leader: '陈舟',
    ),
    TeamGroup(
      eventTitle: '蓝桥杯',
      name: '软件展示 B 队',
      summary: '已有后端同学，准备做一个校园工具类作品。',
      missingRoles: ['前端', 'UI'],
      currentCount: 3,
      maxCount: 5,
      leader: '镜湖夜航',
    ),
    TeamGroup(
      eventTitle: '数学建模',
      name: '能耗预测队',
      summary: '已有数据集和建模思路，缺展示端与论文润色。',
      missingRoles: ['可视化', '论文'],
      currentCount: 2,
      maxCount: 3,
      leader: '陈舟',
    ),
    TeamGroup(
      eventTitle: '数学建模',
      name: '图表分析队',
      summary: '偏 Python 数据处理和图表表达。',
      missingRoles: [],
      currentCount: 3,
      maxCount: 3,
      leader: '苏沅',
    ),
    TeamGroup(
      eventTitle: '挑战杯',
      name: '低碳校园项目组',
      summary: '已有项目书初稿，正在完善路演材料。',
      missingRoles: ['PPT', '路演'],
      currentCount: 4,
      maxCount: 6,
      leader: '苏沅',
    ),
    TeamGroup(
      eventTitle: 'AI 应用赛',
      name: '校园 AI 助手队',
      summary: '想做课程资料整理和组队推荐的小工具。',
      missingRoles: ['前端', '算法', '产品'],
      currentCount: 2,
      maxCount: 5,
      leader: '镜湖夜航',
    ),
  ];
}
