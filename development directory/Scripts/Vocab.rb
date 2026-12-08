#==============================================================================
# ■ Vocab
#------------------------------------------------------------------------------
#  定义了用语和信息。将部分资料定义为常量。用语部分来自于$data_system。
#==============================================================================

module Vocab

  # 商店画面
  ShopBuy         = "buy"
  ShopSell        = "sell"
  ShopCancel      = "cancel"
  Possession      = "Number of possessions"

  # 状态画面
  ExpTotal        = "Current Experience"
  ExpNext         = "Next %s"

  # 存/取档画面
  SaveMessage     = "Save to which slot?"
  LoadMessage     = "Load from which slot?"
  File            = "File"

  # 当多人存在于队伍中时
    # 友情提示：%s 代表主角名称
  PartyName       = "Team of %s"

  # 基本战斗信息
  Emerge          = "%s appears!"
  Preemptive      = "%s starts first to be strong!"
  Surprise        = "%s has been attacked!"
  EscapeStart     = "%s is ready to escape!"
  EscapeFailure   = "However, the escape failed!"

  # 战斗结束信息
  Victory         = "%s wins"
  Defeat          = "%s was defeated."
  ObtainExp       = "Get %s XP"
  ObtainGold      = "Get %s%s money!"
  ObtainItem      = "Found %s!"
  LevelUp         = "%s is already %s %s!"
  ObtainSkill     = "Comprehend %s!"

  # 战斗行动
  DoAttack        = "%s attacked!"
  DoGuard         = "%s protects his weaknesses."
  DoEscape        = "%s escaped."
  DoWait          = "%s is waiting for an opportunity."
  UseItem         = "%s used %s!"

  # 会心一击
  CriticalToEnemy = "Be aware of it!"
  CriticalToActor = "Hated blow !!"

  # 对于角色的行动
    # 友情提示： %1$s 代表角色
    #            %2$s 代表HP/MP
    #            %3$s 代表数量
    
  ActorDamage     = "%s was hurt by %s!"
  ActorLoss       = "%1$s 失去了 %3$s 点的 %2$s！"
  ActorDrain      = "%1$s 的 %3$s 被吸收了%2$s点！"
  ActorNoDamage   = "%s 毫发无伤！"
  ActorNoHit      = "攻击落空! %s 毫发无伤！"
  ActorEvasion    = "%s 闪开了攻击！"
  ActorRecovery   = "%1$s 的 %2$s 回复了%3$s点！"

  # 对于敌人的行动
  EnemyDamage     = "%s was hurt by %s!"
  EnemyLoss       = "%1$s 失去了 %3$s 点的 %2$s！"
  EnemyDrain      = "%1$s 的 %3$s 被吸收了%2$s点！"
  EnemyNoDamage   = "%s 毫发无伤！"
  EnemyNoHit      = "攻击落空! %s 毫发无伤！"
  EnemyEvasion    = "%s 闪开了攻击！"
  EnemyRecovery   = "%1$s 的 %2$s 回复了%3$s点！"

  # 当非物理技能和物品使用无效时。
  ActionFailure   = "对%s 无效！"

  # 等级
  def self.level
    return $data_system.terms.level
  end

  # 等级（略）
  def self.level_a
    return $data_system.terms.level_a
  end

  # 体力
  def self.hp
    return $data_system.terms.hp
  end

  # 体力（略）
  def self.hp_a
    return $data_system.terms.hp_a
  end

  # 魔力
  def self.mp
    return $data_system.terms.mp
  end

  # 魔力（略）
  def self.mp_a
    return $data_system.terms.mp_a
  end

  # 攻击力
  def self.atk
    return $data_system.terms.atk
  end

  # 防御力
  def self.def
    return $data_system.terms.def
  end

  # 精神力
  def self.spi
    return $data_system.terms.spi
  end

  # 敏捷
  def self.agi
    return $data_system.terms.agi
  end

  # 武器
  def self.weapon
    return $data_system.terms.weapon
  end

  # 盾
  def self.armor1
    return $data_system.terms.armor1
  end

  # 头部防具
  def self.armor2
    return $data_system.terms.armor2
  end

  # 身体防具
  def self.armor3
    return $data_system.terms.armor3
  end

  # 装饰品
  def self.armor4
    return $data_system.terms.armor4
  end

  # 武器 1
  def self.weapon1
    return $data_system.terms.weapon1
  end

  # 武器 2
  def self.weapon2
    return $data_system.terms.weapon2
  end

  # 攻击
  def self.attack
    return $data_system.terms.attack
  end

  # 技能
  def self.skill
    return $data_system.terms.skill
  end

  # 防御
  def self.guard
    return $data_system.terms.guard
  end

  # 物品
  def self.item
    return $data_system.terms.item
  end

  # 装备
  def self.equip
    return $data_system.terms.equip
  end

  # 状态
  def self.status
    return $data_system.terms.status
  end

  # 存档
  def self.save
    return $data_system.terms.save
  end

  # 游戏结束
  def self.game_end
    return $data_system.terms.game_end
  end

  # 战斗
  def self.fight
    return $data_system.terms.fight
  end

  # 逃走
  def self.escape
    return $data_system.terms.escape
  end

  # 新的游戏
  def self.new_game
    return $data_system.terms.new_game
  end

  # 继续游戏
  def self.continue
    return $data_system.terms.continue
  end

  # 离开游戏
  def self.shutdown
    return $data_system.terms.shutdown
  end

  # 回到标题画面
  def self.to_title
    return $data_system.terms.to_title
  end

  # 取消
  def self.cancel
    return $data_system.terms.cancel
  end

  # G（通货单位）
  def self.gold
    return $data_system.terms.gold
  end

end
