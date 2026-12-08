#==============================================================================
# ■ Window_EquipItem
#------------------------------------------------------------------------------
# 　装备画面、显示浏览变更装备的候补物品的窗口。
#==============================================================================

class Window_EquipItem < Window_Item
  #--------------------------------------------------------------------------
  # ● 初始化对像
  # ● 初始化对像
  #     x          : 窗口 X 座标
  #     y          : 窗口 Y 座标
  #     width      : 窗口宽度
  #     height     : 窗口高度
  #     actor      : 角色
  #     equip_type : 装备类型（0～4）
  #--------------------------------------------------------------------------
  def initialize(x, y, width, height, actor, equip_type)
    @actor = actor
    if equip_type == 1 and actor.two_swords_style
      equip_type = 0                              # 将「盾」换成「武器2」
    end
    @equip_type = equip_type
    super(x, y, width, height)
  end
  #--------------------------------------------------------------------------
  # ● 判断是否为装备
  #     item : 装备项目
  #--------------------------------------------------------------------------
  def include?(item)
    return true if item == nil
    if @equip_type == 0
      return false unless item.is_a?(RPG::Weapon)
    else
      return false unless item.is_a?(RPG::Armor)
      return false unless item.kind == @equip_type - 1
    end
    return @actor.equippable?(item)
  end
  #--------------------------------------------------------------------------
  # ● 判断是否为有效状态
  #     item : 装备项目
  #--------------------------------------------------------------------------
  def enable?(item)
    return true
  end
end
