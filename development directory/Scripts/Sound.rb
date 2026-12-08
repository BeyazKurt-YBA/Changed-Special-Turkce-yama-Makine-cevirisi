#==============================================================================
# ■ Sound
#------------------------------------------------------------------------------
#  本模组用于播放音效。它从数据库中的$data_system获取设置好的音效并播放。
#==============================================================================

module Sound

  # 游标
  def self.play_cursor
    $data_system.sounds[0].play
  end

  # 确定键
  def self.play_decision
    $data_system.sounds[1].play
  end

  # 取消键
  def self.play_cancel
    $data_system.sounds[2].play
  end

  # 冻结
  def self.play_buzzer
    $data_system.sounds[3].play
  end

  # 装备
  def self.play_equip
    $data_system.sounds[4].play
  end

  # 存档
  def self.play_save
    $data_system.sounds[5].play
  end

  # 读档
  def self.play_load
    $data_system.sounds[6].play
  end

  # 战斗开始
  def self.play_battle_start
    $data_system.sounds[7].play
  end

  # 逃跑
  def self.play_escape
    $data_system.sounds[8].play
  end

  # 敌人攻击
  def self.play_enemy_attack
    $data_system.sounds[9].play
  end

  # 敌人被伤害
  def self.play_enemy_damage
    $data_system.sounds[10].play
  end

  # 敌人被击败
  def self.play_enemy_collapse
    $data_system.sounds[11].play
  end

  # 角色被伤害
  def self.play_actor_damage
    $data_system.sounds[12].play
  end

  # 角色无法战斗
  def self.play_actor_collapse
    $data_system.sounds[13].play
  end

  # 回复
  def self.play_recovery
    $data_system.sounds[14].play
  end

  # 攻击落空
  def self.play_miss
    $data_system.sounds[15].play
  end

  # 闪避
  def self.play_evasion
    $data_system.sounds[16].play
  end

  # 商店
  def self.play_shop
    $data_system.sounds[17].play
  end

  # 使用物品
  def self.play_use_item
    $data_system.sounds[18].play
  end

  # 使用技能
  def self.play_use_skill
    $data_system.sounds[19].play
  end

end
