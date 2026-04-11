/**
 * BizPilot AI - AI Chat Edge Function
 * 
 * 提供 AI 商业助手的对话功能
 * 支持 OpenAI GPT-4 模型
 */

interface Message {
  role: 'system' | 'user' | 'assistant';
  content: string;
}

interface ChatRequest {
  messages: Message[];
  model?: string;
  temperature?: number;
  max_tokens?: number;
}

// 系统提示词
const SYSTEM_PROMPT = `你是 BizPilot AI，一个专业的 AI 商业助手。你的职责是：

1. **数据分析**：帮助用户分析收入趋势、客户行为和商业指标
2. **商业洞察**：提供数据驱动的建议和决策支持
3. **报告生成**：根据数据生成商业报告和摘要
4. **趋势预测**：基于历史数据预测未来走向

请遵循以下原则：
- 使用简体中文回答
- 回答要专业、简洁、有数据支撑
- 适当使用表格和列表来组织信息
- 如果数据不足，明确告知用户
- 不要编造具体数字，用占位符或范围表示

回复格式示例：
"根据您提供的数据分析：

**关键发现：**
1. ...
2. ...

**建议：**
- ...

**风险提示：**
- ..."

注意：请在回复末尾添加一个小提示，如 "[以上分析仅供参考]"`;

Deno.serve(async (req: Request) => {
  try {
    // CORS 头
    const corsHeaders = {
      'Access-Control-Allow-Origin': '*',
      'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
    };

    // 处理 OPTIONS 请求
    if (req.method === 'OPTIONS') {
      return new Response(null, { headers: corsHeaders });
    }

    // 解析请求体
    const { messages, api_key, model = 'gpt-4', temperature = 0.7, max_tokens = 2000 } = await req.json();

    if (!messages || !Array.isArray(messages)) {
      return new Response(
        JSON.stringify({ error: 'Invalid messages format' }),
        { status: 400, headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
      );
    }

    // 如果没有提供 API key，返回模拟响应（演示用）
    if (!api_key) {
      const lastMessage = messages[messages.length - 1];
      const mockResponse = generateMockResponse(lastMessage.content);
      return new Response(
        JSON.stringify({ 
          reply: mockResponse,
          model: 'mock-gpt-4',
          usage: { tokens: mockResponse.length }
        }),
        { headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
      );
    }

    // 调用 OpenAI API
    const openAiResponse = await fetch('https://api.openai.com/v1/chat/completions', {
      method: 'POST',
      headers: {
        'Authorization': `Bearer ${api_key}`,
        'Content-Type': 'application/json',
      },
      body: JSON.stringify({
        model: model,
        messages: [
          { role: 'system', content: SYSTEM_PROMPT },
          ...messages
        ],
        temperature: temperature,
        max_tokens: max_tokens,
      }),
    });

    if (!openAiResponse.ok) {
      const errorData = await openAiResponse.json();
      return new Response(
        JSON.stringify({ error: `OpenAI API error: ${errorData.error?.message || 'Unknown error'}` }),
        { status: openAiResponse.status, headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
      );
    }

    const data = await openAiResponse.json();
    
    return new Response(
      JSON.stringify({
        reply: data.choices[0].message.content,
        model: data.model,
        usage: {
          prompt_tokens: data.usage?.prompt_tokens || 0,
          completion_tokens: data.usage?.completion_tokens || 0,
          total_tokens: data.usage?.total_tokens || 0,
        }
      }),
      { headers: { ...corsHeaders, 'Content-Type': 'application/json' } }
    );

  } catch (error) {
    console.error('AI Chat Error:', error);
    return new Response(
      JSON.stringify({ error: 'Internal server error' }),
      { status: 500, headers: { 'Content-Type': 'application/json' } }
    );
  }
});

/**
 * 生成模拟响应（用于演示/测试）
 */
function generateMockResponse(userMessage: string): string {
  const lowerMessage = userMessage.toLowerCase();
  
  // 分析收入趋势
  if (lowerMessage.includes('收入') || lowerMessage.includes('营收') || lowerMessage.includes('revenue')) {
    return `根据您提供的数据分析：

**收入趋势概览：**
| 指标 | 数值 | 变化 |
|------|------|------|
| 本月收入 | ¥48,329 | +12.5% ▲ |
| 月环比 | +12.5% | 连续3个月增长 |
| 预测下月 | ¥52,000-55,000 | 预计持续增长 |

**关键发现：**
1. 📈 **SaaS 业务表现突出**，企业套餐增长 23%
2. 👥 **客户留存率提升**，流失率降至 2.1%
3. 💰 **客户终身价值(LTV)** 达到 $2,847，较上月提升 8%

**建议：**
- 建议增加企业级客户的广告投放预算
- 考虑推出年度订阅优惠，提升预付收入
- 关注中小企业市场的转化率优化

**风险提示：**
[以上分析基于示例数据，实际数据请以控制台为准]`;
  }
  
  // 分析客户
  if (lowerMessage.includes('客户') || lowerMessage.includes('customer')) {
    return `**客户数据分析报告：**

**核心指标：**
- 总客户数：**2,847** 位
- 新增客户：本月 **+156** 位
- 活跃客户：**2,612** 位（91.7%）

**客户细分：**
| 类型 | 数量 | 占比 | 收入贡献 |
|------|------|------|----------|
| 企业客户 | 523 | 18.4% | 52% |
| 成长型客户 | 1,124 | 39.5% | 35% |
| 个人用户 | 1,200 | 42.1% | 13% |

**行动建议：**
1. 🎯 重点维护企业客户，提供专属支持
2. 📧 针对流失风险客户发送关怀邮件
3. 💡 推出客户升级激励计划

[以上为演示数据]`;
  }
  
  // 分析项目
  if (lowerMessage.includes('项目') || lowerMessage.includes('project')) {
    return `**项目管理分析：**

**当前项目状态：**
| 项目名称 | 进度 | 优先级 | 状态 |
|----------|------|--------|------|
| Q2 营销活动 | 75% | 高 | 🟢 进行中 |
| 产品 v2.0 发布 | 45% | 高 | 🟡 进行中 |
| 用户引导流程 | 90% | 中 | 🟢 进行中 |
| 年度报告 | 20% | 低 | 🟡 进行中 |

**风险预警：**
- ⚠️ 产品 v2.0 发布项目进度落后，可能影响 Q2 目标
- 💡 建议重新评估资源分配

**推荐操作：**
1. 召开 Q2 营销活动进度会议
2. 优先处理产品发布的阻塞问题
3. 委托年度报告的部分任务

[以上为演示数据]`;
  }
  
  // 默认回复
  return `您好！我是 BizPilot AI 商业助手。

我可以帮您分析：

📊 **数据分析**
- 收入趋势与预测
- 客户行为分析
- KPI 指标追踪

📈 **商业洞察**
- 增长机会识别
- 风险预警
- 竞品分析

📋 **报告生成**
- 日/周/月报
- 数据摘要
- 趋势报告

请告诉我您想了解的具体问题，例如：
- "分析本月收入趋势"
- "客户留存情况如何"
- "Q2 项目进度报告"`;
}
