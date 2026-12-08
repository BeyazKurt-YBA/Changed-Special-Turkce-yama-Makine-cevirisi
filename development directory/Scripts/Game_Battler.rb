#==============================================================================
# ■ Game_Battler
#------------------------------------------------------------------------------
# 　处理战斗者的类。这个类作为 Game_Actor 类与 Game_Enemy 类的
# 超级类来使用。
#==============================================================================

class Game_Battler
  #--------------------------------------------------------------------------
  # ● 定义实例变量
  #--------------------------------------------------------------------------
  attr_reader   :battler_name             # 战斗图文件名称
  attr_reader   :battler_hue              # 战斗图色调
  attr_reader   :hp                       # 体力值
  attr_reader   :mp                       # 魔力值
  attr_reader   :action                   # 战斗行动
  attr_accessor :hidden                   # 隐藏标志
  attr_accessor :immortal                 # 不死身标志
  attr_accessor :animation_id             # 动画 ID
  attr_accessor :animation_mirror         # 动画纵向翻转标志
  attr_accessor :white_flash              # 白色屏幕闪烁标志
  attr_accessor :blink                    # 闪烁标志
  attr_accessor :collapse                 # 倒下标志
  attr_reader   :skipped                  # 行动结果：跳过标志
  attr_reader   :missed                   # 行动结果：落空标志
  attr_reader   :evaded                   # 行动结果：闪躲标志
  attr_reader   :critical                 # 行动结果：会心一击标志
  attr_reader   :absorbed                 # 行动结果：吸收标志
  attr_reader   :hp_damage                # 行动结果：体力伤害标志
  attr_reader   :mp_damage                # 行动结果：魔力伤害标志
  #--------------------------------------------------------------------------
  # ● 初始化对像
  #--------------------------------------------------------------------------
  def initialize
    @battler_name = ""
    @battler_hue = 0
    @hp = 0
    @mp = 0
    @action = Game_BattleAction.new(self)
    @states = []                    # 状态（ID数组）
    @state_turns = {}               # 状态剩馀回合（哈希表）
    @hidden = false   
    @immortal = false
    clear_extra_values
    clear_sprite_effects
    clear_action_results
  end
  #--------------------------------------------------------------------------
  # ● 清除能力值变量
  #--------------------------------------------------------------------------
  def clear_extra_values
    @maxhp_plus = 0
    @maxmp_plus = 0
    @atk_plus = 0
    @def_plus = 0
    @spi_plus = 0
    @agi_plus = 0
  end
  #--------------------------------------------------------------------------
  # ● 清除精灵效果变量
  #--------------------------------------------------------------------------
  def clear_sprite_effects
    @animation_id = 0
    @animation_mirror = false
    @white_flash = false
    @blink = false
    @collapse = false
  end
  #--------------------------------------------------------------------------
  # ● 清除行动结果变数
  #--------------------------------------------------------------------------
  def clear_action_results
    @skipped = false
    @missed = false
    @evaded = false
    @critical = false
    @absorbed = false
    @hp_damage = 0
    @mp_damage = 0
    @added_states = []              # 附加状态（ID数组）
    @removed_states = []            # 移除状态（ID数组）
    @remained_states = []           # 剩馀状态（ID数组）
  end
  #--------------------------------------------------------------------------
  # ● 获取状态对象数组
  #--------------------------------------------------------------------------
  def states
    result = []
    for i in @states
      result.push($data_states[i])
    end
    return result
  end
  #--------------------------------------------------------------------------
  # ● 获取先前行动所附加的状态
  #--------------------------------------------------------------------------
  def added_states
    result = []
    for i in @added_states
      result.push($data_states[i])
    end
    return result
  end
  #--------------------------------------------------------------------------
  # ● 获取先前行动所移除的状态
  #--------------------------------------------------------------------------
  def removed_states
    result = []
    for i in @removed_states
      result.push($data_states[i])
    end
    return result
  end
  #--------------------------------------------------------------------------
  # ● 获取先前行动後所剩馀的状态  
  #    已用过的，例如：尝试把以睡着的角色附加睡眠状态
  #--------------------------------------------------------------------------
  def remained_states
    result = []
    for i in @remained_states
      result.push($data_states[i])
    end
    return result
  end
  #--------------------------------------------------------------------------
  # ● 判断先前行动是否对状态有效果
  #--------------------------------------------------------------------------
  def states_active?
    return true unless @added_states.empty?
    return true unless @removed_states.empty?
    return true unless @remained_states.empty?
    return false
  end
  #--------------------------------------------------------------------------
  # ● 获取 最大体力值 上限
  #--------------------------------------------------------------------------
  def maxhp_limit
    return 999999
  end
  #--------------------------------------------------------------------------
  # ● 获取 最大体力值 
  #--------------------------------------------------------------------------
  def maxhp
    return [[base_maxhp + @maxhp_plus, 1].max, maxhp_limit].min
  end
  #--------------------------------------------------------------------------
  # ● 获取 最大魔力值 
  #--------------------------------------------------------------------------
  def maxmp
    return [[base_maxmp + @maxmp_plus, 0].max, 9999].min
  end
  #--------------------------------------------------------------------------
  # ● 获取 攻击力
  #--------------------------------------------------------------------------
  def atk
    n = [[base_atk + @atk_plus, 1].max, 999].min
    for state in states do n *= state.atk_rate / 100.0 end
    n = [[Integer(n), 1].max, 999].min
    return n
  end
  #--------------------------------------------------------------------------
  # ● 获取 防御力
  #--------------------------------------------------------------------------
  def def
    n = [[base_def + @def_plus, 1].max, 999].min
    for state in states do n *= state.def_rate / 100.0 end
    n = [[Integer(n), 1].max, 999].min
    return n
  end
  #--------------------------------------------------------------------------
  # ● 获取 精神力
  #--------------------------------------------------------------------------
  def spi
    n = [[base_spi + @spi_plus, 1].max, 999].min
    for state in states do n *= state.spi_rate / 100.0 end
    n = [[Integer(n), 1].max, 999].min
    return n
  end
  #--------------------------------------------------------------------------
  # ● 获取 敏捷
  #--------------------------------------------------------------------------
  def agi
    n = [[base_agi + @agi_plus, 1].max, 999].min
    for state in states do n *= state.agi_rate / 100.0 end
    n = [[Integer(n), 1].max, 999].min
    return n
  end
  #--------------------------------------------------------------------------
  # ● 获取「强力防御」选项
  #--------------------------------------------------------------------------
  def super_guard
    return false
  end
  #--------------------------------------------------------------------------
  # ● 获取「快速攻击」武器选项
  #--------------------------------------------------------------------------
  def fast_attack
    return false
  end
  #--------------------------------------------------------------------------
  # ● 获取「双重攻击」武器选项
  #--------------------------------------------------------------------------
  def dual_attack
    return false
  end
  #--------------------------------------------------------------------------
  # ● 获取「防止会心一击」防具选项
  #--------------------------------------------------------------------------
  def prevent_critical
    return false
  end
  #--------------------------------------------------------------------------
  # ● 获取「消耗一半魔力」防具选项
  #--------------------------------------------------------------------------
  def half_mp_cost
    return false
  end
  #--------------------------------------------------------------------------
  # ● 设置 MaxHP
  #     new_maxhp : 新的 MaxHP
  #--------------------------------------------------------------------------
  def maxhp=(new_maxhp)
    @maxhp_plus += new_maxhp - self.maxhp
    @maxhp_plus = [[@maxhp_plus, -9999].max, 9999].min
    @hp = [@hp, self.maxhp].min
  end
  #--------------------------------------------------------------------------
  # ● 设置 MaxMP
  #     new_maxmp : 新的 MaxMP
  #--------------------------------------------------------------------------
  def maxmp=(new_maxmp)
    @maxmp_plus += new_maxmp - self.maxmp
    @maxmp_plus = [[@maxmp_plus, -9999].max, 9999].min
    @mp = [@mp, self.maxmp].min
  end
  #--------------------------------------------------------------------------
  # ● 设置攻击力
  #     new_atk : 新的 攻击力
  #--------------------------------------------------------------------------
  def atk=(new_atk)
    @atk_plus += new_atk - self.atk
    @atk_plus = [[@atk_plus, -999].max, 999].min
  end
  #--------------------------------------------------------------------------
  # ● 设置防御力
  #     new_def : 新的 防御力
  #--------------------------------------------------------------------------
  def def=(new_def)
    @def_plus += new_def - self.def
    @def_plus = [[@def_plus, -999].max, 999].min
  end
  #--------------------------------------------------------------------------
  # ● 设置精神力
  #     new_spi : 新的 精神力
  #--------------------------------------------------------------------------
  def spi=(new_spi)
    @spi_plus += new_spi - self.spi
    @spi_plus = [[@spi_plus, -999].max, 999].min
  end
  #--------------------------------------------------------------------------
  # ● 设置敏捷
  #     new_agi : 新的 敏捷
  #--------------------------------------------------------------------------
  def agi=(new_agi)
    @agi_plus += new_agi - self.agi
    @agi_plus = [[@agi_plus, -999].max, 999].min
  end
  #--------------------------------------------------------------------------
  # ● 更改 HP
  #     hp : 新的 HP
  #--------------------------------------------------------------------------
  def hp=(hp)
    @hp = [[hp, maxhp].min, 0].max
    if @hp == 0 and not state?(1) and not @immortal
      add_state(1)                # 附加「无法战斗」状态（1号状态）
      @added_states.push(1)
    elsif @hp > 0 and state?(1)
      remove_state(1)             # 移除「无法战斗」状态（1号状态）
      @removed_states.push(1)
    end
  end
  #--------------------------------------------------------------------------
  # ● 更改 MP
  #     mp : 新的 MP
  #--------------------------------------------------------------------------
  def mp=(mp)
    @mp = [[mp, maxmp].min, 0].max
  end
  #--------------------------------------------------------------------------
  # ● 全回复
  #--------------------------------------------------------------------------
  def recover_all
    @hp = maxhp
    @mp = maxmp
    for i in @states.clone do remove_state(i) end
  end
  #--------------------------------------------------------------------------
  # ● 战斗不能判定
  #--------------------------------------------------------------------------
  def dead?
    return (not @hidden and @hp == 0 and not @immortal)
  end
  #--------------------------------------------------------------------------
  # ● 存在判定
  #--------------------------------------------------------------------------
  def exist?
    return (not @hidden and not dead?)
  end
  #--------------------------------------------------------------------------
  # ● 可以输入命令判定
  #--------------------------------------------------------------------------
  def inputable?
    return (not @hidden and restriction <= 1)
  end
  #--------------------------------------------------------------------------
  # ● 可以行动判定
  #--------------------------------------------------------------------------
  def movable?
    return (not @hidden and restriction < 4)
  end
  #--------------------------------------------------------------------------
  # ● 回避可能判定
  #--------------------------------------------------------------------------
  def parriable?
    return (not @hidden and restriction < 5)
  end
  #--------------------------------------------------------------------------
  # ● 沈默状态判断
  #--------------------------------------------------------------------------
  def silent?
    return (not @hidden and restriction == 1)
  end
  #--------------------------------------------------------------------------
  # ● 暴走状态判定
  #--------------------------------------------------------------------------
  def berserker?
    return (not @hidden and restriction == 2)
  end
  #--------------------------------------------------------------------------
  # ● 丧乱状态判定
  #--------------------------------------------------------------------------
  def confusion?
    return (not @hidden and restriction == 3)
  end
  #--------------------------------------------------------------------------
  # ● 防御中判定
  #--------------------------------------------------------------------------
  def guarding?
    return @action.guard?
  end
  #--------------------------------------------------------------------------
  # ● 获取属性修正值
  #     element_id : 属性ID
  #--------------------------------------------------------------------------
  def element_rate(element_id)
    return 100
  end
  #--------------------------------------------------------------------------
  # ● 附加状态成功率
  #--------------------------------------------------------------------------
  def state_probability(state_id)
    return 0
  end
  #--------------------------------------------------------------------------
  # ● 状态无效判定
  #     state_id : 状态ID
  #--------------------------------------------------------------------------
  def state_resist?(state_id)
    return false
  end
  #--------------------------------------------------------------------------
  # ● 获取普通攻击属性
  #--------------------------------------------------------------------------
  def element_set
    return []
  end
  #--------------------------------------------------------------------------
  # ● 获取普通攻击状态变化(+)
  #--------------------------------------------------------------------------
  def plus_state_set
    return []
  end
  #--------------------------------------------------------------------------
  # ● 获取普通攻击状态变化(-)
  #--------------------------------------------------------------------------
  def minus_state_set
    return []
  end
  #--------------------------------------------------------------------------
  # ● 检查状态
  #     state_id : 状态ID
  #    如该状态存在则返回true。
  #--------------------------------------------------------------------------
  def state?(state_id)
    return @states.include?(state_id)
  end
  #--------------------------------------------------------------------------
  # ● 判断状态是否已满
  #     state_id : 状态ID
  #    如该状态的剩余回合数等于该状态自动移除的回合数则返回true
  #--------------------------------------------------------------------------
  def state_full?(state_id)
    return false unless state?(state_id)
    return @state_turns[state_id] == $data_states[state_id].hold_turn
  end
  #--------------------------------------------------------------------------
  # ● 判断状态无视
  #     state_id : 状态ID
  #    当下列条件符合时返回true
  #     ● 如即将附加的 A 状态存在于 B 状态的「解除状态」列表中
  #     ● 如 B 状态不存在于即将附加的 A 状态的「解除状态」列表中
  #    例如：尝试使已经 无法战斗 的角色附加 中毒 状态
  #     然而并不适用于附加 攻击提升 状态于已中 攻击低下 状态的角色
  #--------------------------------------------------------------------------
  def state_ignore?(state_id)
    for state in states
      if state.state_set.include?(state_id) and
         not $data_states[state_id].state_set.include?(state.id)
        return true
      end
    end
    return false
  end
  #--------------------------------------------------------------------------
  # ● 判断状态抵销
  #     state_id : 状态ID
  #    当下列条件符合时返回true
  #     * 新状态的「与反效果状态抵销」的选项钩上时
  #     * 新状态的「解除状态」列表中含有目前已经有的状态之一
  #    例如：附加 攻击提升 状态于已中 攻击低下 状态的角色
  #--------------------------------------------------------------------------
  def state_offset?(state_id)
    return false unless $data_states[state_id].offset_by_opposite
    for i in @states
      return true if $data_states[state_id].state_set.include?(i)
    end
    return false
  end
  #--------------------------------------------------------------------------
  # ● 状态排列
  #    将状态列表依照优先度排列，高优先度的状态排在前面。
  #--------------------------------------------------------------------------
  def sort_states
    @states.sort! do |a, b|
      state_a = $data_states[a]
      state_b = $data_states[b]
      if state_a.priority != state_b.priority
        state_b.priority <=> state_a.priority
      else
        a <=> b
      end
    end
  end
  #--------------------------------------------------------------------------
  # ● 附加状态
  #     state_id : 状态 ID
  #--------------------------------------------------------------------------
  def add_state(state_id)
    state = $data_states[state_id]        # 获取状态资料
    return if state == nil                # 资料是否为空？
    return if state_ignore?(state_id)     # 状态是否无视？
    unless state?(state_id)               # 状态是否存在？
      unless state_offset?(state_id)      # 状态是否抵销？
        @states.push(state_id)            # 加入状态
      end
      if state_id == 1                    # 如状态是「无法战斗」（1号状态）
        @hp = 0                           # 设体力为0
      end
      unless inputable?                   # 除非角色无法输入命令
        @action.clear                     # 清除所有行动
      end
      for i in state.state_set            # 获取「移除状态」列表
        remove_state(i)                   # 移除状态
        @removed_states.delete(i)         # 清除
      end
      sort_states                         # 依照优先度排列状态
    end
    @state_turns[state_id] = state.hold_turn    # 设置回合数
  end
  #--------------------------------------------------------------------------
  # ● 解除状态
  #     state_id : 状态 ID
  #--------------------------------------------------------------------------
  def remove_state(state_id)
    return unless state?(state_id)        # 状态是否存在？
    if state_id == 1 and @hp == 0         # 状态是否为「无法战斗」
      @hp = 1                             # 设置体力为1
    end
    @states.delete(state_id)              # 从 @states 移除
    @state_turns.delete(state_id)         # 从 @state_turns 移除
  end
  #--------------------------------------------------------------------------
  # ● 获取限制
  #    从当前附加的状态中获取最大的限制
  #--------------------------------------------------------------------------
  def restriction
    restriction_max = 0
    for state in states
      if state.restriction >= restriction_max
        restriction_max = state.restriction
      end
    end
    return restriction_max
  end
  #--------------------------------------------------------------------------
  # ● 判断状态 [连续伤害]
  #--------------------------------------------------------------------------
  def slip_damage?
    for state in states
      return true if state.slip_damage
    end
    return false
  end
  #--------------------------------------------------------------------------
  # ● 判断状态 [减少命中率]
  #--------------------------------------------------------------------------
  def reduce_hit_ratio?
    for state in states
      return true if state.reduce_hit_ratio
    end
    return false
  end
  #--------------------------------------------------------------------------
  # ● 获取最重要的状态存在讯息
  #--------------------------------------------------------------------------
  def most_important_state_text
    for state in states
      return state.message3 unless state.message3.empty?
    end
    return ""
  end
  #--------------------------------------------------------------------------
  # ● 解除战斗用状态 (战斗结束时调用)
  #--------------------------------------------------------------------------
  def remove_states_battle
    for state in states
      remove_state(state.id) if state.battle_only
    end
  end
  #--------------------------------------------------------------------------
  # ● 状态自然解除 (回合改变时调用)
  #--------------------------------------------------------------------------
  def remove_states_auto
    clear_action_results
    for i in @state_turns.keys.clone
      if @state_turns[i] > 0
        @state_turns[i] -= 1
      elsif rand(100) < $data_states[i].auto_release_prob
        remove_state(i)
        @removed_states.push(i)
      end
    end
  end
  #--------------------------------------------------------------------------
  # ● 状态攻击解除 (受到物理伤害时调用)
  #--------------------------------------------------------------------------
  def remove_states_shock
    for state in states
      if state.release_by_damage
        remove_state(state.id)
        @removed_states.push(state.id)
      end
    end
  end
  #--------------------------------------------------------------------------
  # ● 计算技能消耗魔力
  #     skill : 技能
  #--------------------------------------------------------------------------
  def calc_mp_cost(skill)
    if half_mp_cost
      return skill.mp_cost / 2
    else
      return skill.mp_cost
    end
  end
  #--------------------------------------------------------------------------
  # ● 可以使用技能的判定
  #     skill : 技能
  #--------------------------------------------------------------------------
  def skill_can_use?(skill)
    return false unless skill.is_a?(RPG::Skill)
    return false unless movable?
    return false if silent? and skill.spi_f > 0
    return false if calc_mp_cost(skill) > mp
    if $game_temp.in_battle
      return skill.battle_ok?
    else
      return skill.menu_ok?
    end
  end
  #--------------------------------------------------------------------------
  # ● 计算最後命中率
  #     user : 攻击者，技能或物品的使用者
  #     obj  : 使用的技能或物品(普通攻击时为nil)
  #--------------------------------------------------------------------------
  def calc_hit(user, obj = nil)
    if obj == nil                           # 普通攻击
      hit = user.hit                        # 获取命中率
      physical = true
    elsif obj.is_a?(RPG::Skill)             # 技能攻击
      hit = obj.hit                         # 获取命中率
      physical = obj.physical_attack
    else                                    # 物品攻击
      hit = 100                             # 设命中率为100％
      physical = obj.physical_attack
    end
    if physical                             # 物理攻击
      hit /= 4 if user.reduce_hit_ratio?    # 中了暗黑状态时命中率降低为25％
    end
    return hit
  end
  #--------------------------------------------------------------------------
  # ● 计算最後闪躲率
  #     user : 攻击者，技能或物品的使用者
  #     obj  : 使用的技能或物品(普通攻击时为nil)
  #--------------------------------------------------------------------------
  def calc_eva(user, obj = nil)
    eva = self.eva
    unless obj == nil                       # 当obj为物品或技能
      eva = 0 unless obj.physical_attack    # 非物理攻击时闪躲率 0%
    end
    unless parriable?                       # 无法闪躲的场合
      eva = 0                               # 闪躲率为 0%
    end
    return eva
  end
  #--------------------------------------------------------------------------
  # ● 计算普通攻击伤害
  #     attacker : 攻击者
  #    计算结果赋值入 @hp_damage
  #--------------------------------------------------------------------------
  def make_attack_damage_value(attacker)
    damage = attacker.atk * 4 - self.def * 2        # 基础计算
    damage = 0 if damage < 0                        # 设负数伤害为 0
    damage *= elements_max_rate(attacker.element_set)   # 属性校正
    damage /= 100
    if damage == 0                                  # 若伤害为 0
      damage = rand(2)                              # 一半机率伤害为1
    elsif damage > 0                                # 若伤害为正数
      @critical = (rand(100) < attacker.cri)        # 会心一击判断
      @critical = false if prevent_critical         # 防止会心一击判断
      damage *= 3 if @critical                      # 会心一击校正
    end
    damage = apply_variance(damage, 20)             # 分散度
    damage = apply_guard(damage)                    # 防御校正
    @hp_damage = damage                             # 体力伤害
  end
  #--------------------------------------------------------------------------
  # ● 计算技能/物品伤害
  #     user : 技能或物品的使用者
  #     obj  : 使用的技能或物品
  #    计算结果赋值入 @hp_damage
  #--------------------------------------------------------------------------
  def make_obj_damage_value(user, obj)
    damage = obj.base_damage                        # 基础计算
    if damage > 0                                   # 若伤害为正
      damage += user.atk * 4 * obj.atk_f / 100      # 使用者攻击力关系度
      damage += user.spi * 2 * obj.spi_f / 100      # 使用者精神力关系度
      unless obj.ignore_defense                     # 除非无视防御力
        damage -= self.def * 2 * obj.atk_f / 100    # 目标攻击力关系度
        damage -= self.spi * 1 * obj.spi_f / 100    # 目标精神力关系度
      end
      damage = 0 if damage < 0                      # 设负数伤害为0
    elsif damage < 0                                # 若伤害为负
      damage -= user.atk * 4 * obj.atk_f / 100      # 使用者攻击力关系度
      damage -= user.spi * 2 * obj.spi_f / 100      # 使用者精神力关系度
    end
    damage *= elements_max_rate(obj.element_set)    # 属性校正
    damage /= 100
    damage = apply_variance(damage, obj.variance)   # 分散度
    damage = apply_guard(damage)                    # 防御校正
    if obj.damage_to_mp  
      @mp_damage = damage                           # 伤害魔力
    else
      @hp_damage = damage                           # 伤害体力
    end
  end
  #--------------------------------------------------------------------------
  # ● 计算吸收效果
  #     user : 技能或物品的使用者
  #     obj  : 使用的技能或物品
  #    @hp_damage 和 @mp_damage 必须先在此之前计算好。
  #--------------------------------------------------------------------------
  def make_obj_absorb_effect(user, obj)
    if obj.absorb_damage                        # 若「吸收伤害」
      @hp_damage = [self.hp, @hp_damage].min    # 体力伤害范围校正
      @mp_damage = [self.mp, @mp_damage].min    # 魔力伤害范围校正
      if @hp_damage > 0 or @mp_damage > 0       # 伤害为正数？
        @absorbed = true                        # 打开吸收标志
      end
    end
  end
  #--------------------------------------------------------------------------
  # ● 计算使用物品的体力回复量
  #--------------------------------------------------------------------------
  def calc_hp_recovery(user, item)
    result = maxhp * item.hp_recovery_rate / 100 + item.hp_recovery
    result *= 2 if user.pharmacology    # 「药物知识」效果加成2倍
    return result
  end
  #--------------------------------------------------------------------------
  # ● 计算使用物品的魔力回复量
  #--------------------------------------------------------------------------
  def calc_mp_recovery(user, item)
    result = maxmp * item.mp_recovery_rate / 100 + item.mp_recovery
    result *= 2 if user.pharmacology    # 「药物知识」效果加成2倍
    return result
  end
  #--------------------------------------------------------------------------
  # ● 获取最大属性调整量
  #     element_set : 属性列表
  #    返回效果最大的属性
  #--------------------------------------------------------------------------
  def elements_max_rate(element_set)
    return 100 if element_set.empty?                # 判断是否有属性列表
    rate_list = []
    for i in element_set
      rate_list.push(element_rate(i))
    end
    return rate_list.max
  end
  #--------------------------------------------------------------------------
  # ● 计算分散度
  #     damage   : 伤害
  #     variance : 分散度
  #--------------------------------------------------------------------------
  def apply_variance(damage, variance)
    if damage != 0                                  # 若伤害不为0
      amp = [damage.abs * variance / 100, 0].max    # 计算极差
      damage += rand(amp+1) + rand(amp+1) - amp     # 执行分散度
    end
    return damage
  end
  #--------------------------------------------------------------------------
  # ● 计算防御校正
  #     damage : 伤害
  #--------------------------------------------------------------------------
  def apply_guard(damage)
    if damage > 0 and guarding?                     # 判断是否防御中
      damage /= super_guard ? 4 : 2                 # 降低伤害
    end
    return damage
  end
  #--------------------------------------------------------------------------
  # ● 伤害效果
  #     user : 技能或物品使用者
  #    @hp_damage、@mp_damage、或@absorbed需要在此之前计算完毕。
  #--------------------------------------------------------------------------
  def execute_damage(user)
    if @hp_damage > 0           # 若伤害为正数
      remove_states_shock       # 攻击移除状态
    end
    self.hp -= @hp_damage
    self.mp -= @mp_damage
    if @absorbed                # 若吸收
      user.hp += @hp_damage
      user.mp += @mp_damage
    end
  end
  #--------------------------------------------------------------------------
  # ● 计算状态变化
  #     obj : 技能、物品或攻击者
  #--------------------------------------------------------------------------
  def apply_state_changes(obj)
    plus = obj.plus_state_set             # 获取状态变化(+)
    minus = obj.minus_state_set           # 获取状态变化(-)
    for i in plus                         # 状态变化(+)
      next if state_resist?(i)            # 判断状态是否无效
      next if dead?                       # 判断是否无法战斗
      next if i == 1 and @immortal        # 判断是否为不死身
      if state?(i)                        # 判断状态是否已存在
        @remained_states.push(i)          # 记录为变更状态
        next
      end
      if rand(100) < state_probability(i) # 计算状态机率
        add_state(i)                      # 附加状态
        @added_states.push(i)             # 记录已附加状态
      end
    end
    for i in minus                        # 状态变化(-)
      next unless state?(i)               # 判断状态是否已存在
      remove_state(i)                     # 移除状态
      @removed_states.push(i)             # 记录以移除状态
    end
    for i in @added_states & @removed_states  # 清除附加和移除状态
      @added_states.delete(i)
      @removed_states.delete(i)
    end
  end
  #--------------------------------------------------------------------------
  # ● 判断是否普通攻击
  #     attacker : 攻击者
  #--------------------------------------------------------------------------
  def attack_effective?(attacker)
    if dead?
      return false
    end
    return true
  end
  #--------------------------------------------------------------------------
  # ● 发动普通攻击
  #     attacker : 攻击者
  #--------------------------------------------------------------------------
  def attack_effect(attacker)
    clear_action_results
    unless attack_effective?(attacker)
      @skipped = true
      return
    end
    if rand(100) >= calc_hit(attacker)            # 计算命中率
      @missed = true
      return
    end
    if rand(100) < calc_eva(attacker)             # 计算闪躲率
      @evaded = true
      return
    end
    make_attack_damage_value(attacker)            # 计算伤害
    execute_damage(attacker)                      # 伤害效果
    if @hp_damage == 0                            # 判断是否有物理伤害
      return                                    
    end
    apply_state_changes(attacker)                 # 增减状态
  end
  #--------------------------------------------------------------------------
  # ● 判断技能攻击
  #     user  : 技能使用者
  #     skill : 技能
  #--------------------------------------------------------------------------
  def skill_effective?(user, skill)
    if skill.for_dead_friend? != dead?
      return false
    end
    if not $game_temp.in_battle and skill.for_friend?
      return skill_test(user, skill)
    end
    return true
  end
  #--------------------------------------------------------------------------
  # ● 技能使用测试
  #     user  : 技能使用者
  #     skill : 技能
  #    用来判断如：角色是否已经补满体力而不能再使用回复技能。
  #--------------------------------------------------------------------------
  def skill_test(user, skill)
    tester = self.clone
    tester.make_obj_damage_value(user, skill)
    tester.apply_state_changes(skill)
    if tester.hp_damage < 0
      return true if tester.hp < tester.maxhp
    end
    if tester.mp_damage < 0
      return true if tester.mp < tester.maxmp
    end
    return true unless tester.added_states.empty?
    return true unless tester.removed_states.empty?
    return false
  end
  #--------------------------------------------------------------------------
  # ● 技能效果发动
  #     user  : 技能使用者
  #     skill : 技能
  #--------------------------------------------------------------------------
  def skill_effect(user, skill)
    clear_action_results
    unless skill_effective?(user, skill)
      @skipped = true
      return
    end
    if rand(100) >= calc_hit(user, skill)         # 计算命中率
      @missed = true
      return
    end
    if rand(100) < calc_eva(user, skill)          # 计算闪躲率
      @evaded = true
      return
    end
    make_obj_damage_value(user, skill)            # 计算伤害
    make_obj_absorb_effect(user, skill)           # 计算吸收效果
    execute_damage(user)                          # 伤害效果
    if skill.physical_attack and @hp_damage == 0  # 判断是否物理伤害
      return                                    
    end
    apply_state_changes(skill)                    # 增减状态
  end
  #--------------------------------------------------------------------------
  # ● 判断物品能否使用
  #     user : 物品使用者
  #     item : 物品
  #--------------------------------------------------------------------------
  def item_effective?(user, item)
    if item.for_dead_friend? != dead?
      return false
    end
    if not $game_temp.in_battle and item.for_friend?
      return item_test(user, item)
    end
    return true
  end
  #--------------------------------------------------------------------------
  # ● 物品使用测试
  #     user : 物品使用者
  #     item : 物品
  #    用来判断如：角色是否已经补满体力而不能再使用回复物品。
  #--------------------------------------------------------------------------
  def item_test(user, item)
    tester = self.clone
    tester.make_obj_damage_value(user, item)
    tester.apply_state_changes(item)
    if tester.hp_damage < 0 or tester.calc_hp_recovery(user, item) > 0
      return true if tester.hp < tester.maxhp
    end
    if tester.mp_damage < 0 or tester.calc_mp_recovery(user, item) > 0
      return true if tester.mp < tester.maxmp
    end
    return true unless tester.added_states.empty?
    return true unless tester.removed_states.empty?
    return true if item.parameter_type > 0
    return false
  end
  #--------------------------------------------------------------------------
  # ● 发动物品效果
  #     user : 物品使用者
  #     item : 物品
  #--------------------------------------------------------------------------
  def item_effect(user, item)
    clear_action_results
    unless item_effective?(user, item)
      @skipped = true
      return
    end
    if rand(100) >= calc_hit(user, item)          # 计算命中率
      @missed = true
      return
    end
    if rand(100) < calc_eva(user, item)           # 计算闪躲率
      @evaded = true
      return
    end
    hp_recovery = calc_hp_recovery(user, item)    # 计算体力回复量
    mp_recovery = calc_mp_recovery(user, item)    # 计算魔力回复量
    make_obj_damage_value(user, item)             # 计算伤害
    @hp_damage -= hp_recovery                     # 体力伤害减去回复量
    @mp_damage -= mp_recovery                     # 魔力伤害减去回复量
    make_obj_absorb_effect(user, item)            # 计算吸收效果
    execute_damage(user)                          # 伤害效果
    item_growth_effect(user, item)                # 能力值提升效果
    if item.physical_attack and @hp_damage == 0   # 判断是否物理伤害
      return                                    
    end
    apply_state_changes(item)                     # 增减状态
  end
  #--------------------------------------------------------------------------
  # ● 发动能力值提升效果
  #     user : 物品使用者
  #     item : 物品
  #--------------------------------------------------------------------------
  def item_growth_effect(user, item)
    if item.parameter_type > 0 and item.parameter_points != 0
      case item.parameter_type
      when 1  # 体力最大值
        @maxhp_plus += item.parameter_points
      when 2  # 魔力最大值
        @maxmp_plus += item.parameter_points
      when 3  # 攻击力
        @atk_plus += item.parameter_points
      when 4  # 防御力
        @def_plus += item.parameter_points
      when 5  # 精神力
        @spi_plus += item.parameter_points
      when 6  # 敏捷
        @agi_plus += item.parameter_points
      end
    end
  end
  #--------------------------------------------------------------------------
  # ● 发动连续伤害效果
  #--------------------------------------------------------------------------
  def slip_damage_effect
    if slip_damage? and @hp > 0
      @hp_damage = apply_variance(maxhp / 10, 10)
      @hp_damage = @hp - 1 if @hp_damage >= @hp
      self.hp -= @hp_damage
    end
  end
end
