"""SpriteColision + SpriteColisionAction — ports of the two collision/physics
base classes (engine/sprite/SpriteColision.smali, SpriteColisionAction.smali).

updateMe order (SpriteColision.updateMe):
  updateStart -> updateAction (if life>0) -> gravitation -> fall-off-map check
  -> colisionOnSprites -> jump -> colisionOnMask -> setXYonanySprite
  -> colisionPlus -> colisionOnCanvasAndMoveMap; then bookkeeping
  (destYB, sumaSpadania, destX/destY reset, oldObX/Y refresh).

Result codes for colisionRectDownUpSpriteInt / LeftRightOnSprite:
  1 = right side, 2 = left side, 3 = landed on top, 4 = hit from below,
  12 = vertical overlap without side match.
"""
import math

from .sprite import Sprite


class SpriteColision(Sprite):
    # instance state (SpriteColision)
    idXmask = 0
    idYmask = 0
    idXmask2 = 0
    idYmask2 = 0
    wtest = 0
    htest = 0
    sumaSpadania = 0.0
    a = 25.0

    def __init__(self, theid, posx, posy, id_in_vector, id_static):
        super().__init__(theid, posx, posy, id_in_vector, id_static)
        self.idXmask = 0
        self.idYmask = 0
        self.wtest = 0
        self.htest = 0
        self.idXmask2 = 0
        self.idYmask2 = 0
        self.sumaSpadania = 0.0
        self.a = 25.0

    # hooks (all empty in original)
    def update_start(self, dt, id_):
        pass

    def update_action(self, dt, id_):
        pass

    def gravitation(self, dt, id_):
        pass

    def jump(self, dt, id_):
        pass

    def colision_plus(self, dt):
        pass

    def set_x_y_on_any_sprite(self, dt, id_):
        pass

    def colision_on_canvas_and_move_map(self, dt, id_):
        pass

    def change_y_hook(self, dt):
        pass

    def action_colision_down(self, id_, dt, x, y):
        pass

    def action_colision_down_floor(self, id_, dt, x, y):
        pass

    def action_colision_up(self, id_, dt, x, y):
        pass

    def action_colison_left(self, id_, dt, x, y):
        pass

    def action_colison_right(self, id_, dt, x, y):
        pass

    def action_colison_on_sprite(self, s, result):
        pass

    def action_start_colsion_on_sprite(self, dt):
        pass

    def start_colision(self, dt):
        pass

    def make_dead(self):
        self.deadAnim = True
        self.a = -4.0

    def finish_by_player_hook(self):
        self.inMap = False

    # --- SpriteColision.updateMe ---
    def update_me(self, dt, id_):
        from .tiled_map import TiledMap
        self.update_start(dt, id_)

        if self.life > 0:
            self.update_action(dt, id_)

        self.gravitation(dt, id_)

        # fell off the map bottom
        if self.get_ob_y() > float(TiledMap.get_px_h()):
            self.finish_by_player_hook()

        if self.life > 0:
            self.colision_on_sprites(dt, id_)
            self.jump(dt, id_)
            self.colision_on_mask(dt)
            self.set_x_y_on_any_sprite(dt, id_)
            self.colision_plus(dt)
            self.colision_on_canvas_and_move_map(dt, id_)

            if self.destY != 0:
                self.destYB = self.destY
            self.sumaSpadania += self.destY
            self.destY = 0.0
            self.destX = 0.0
        else:
            self.change_y_hook(dt)

        if int(self.oldObY) != int(self.oby):
            self.oldObY = self.oby
        if int(self.oldObX) != int(self.obx):
            self.oldObX = self.obx

    # --- colisionOnMask ---
    def colision_on_mask(self, dt):
        from .tiled_map import TiledMap
        idXmask = int(self.get_ob_x() / TiledMap.pxWoneBrick - 1.0)
        idYmask = int(self.get_ob_y() / TiledMap.pxHoneBrick - 1.0)
        wtest = int(self.width / TiledMap.pxWoneBrick + 2.0)
        htest = int(self.height / TiledMap.pxHoneBrick + 3.0)
        idYmask2 = idYmask + htest
        idXmask2 = idXmask + wtest

        if idYmask < 0:
            idYmask = 0
        if idYmask2 < 0:
            idYmask2 = 0
        size = len(TiledMap.maskVector)
        if idYmask >= size:
            idYmask = size - 1
        if idYmask2 >= size:
            idYmask2 = size - 1
        row_size = len(TiledMap.maskVector[idYmask])
        if idXmask < 0:
            idXmask = 0
        if idXmask2 < 0:
            idXmask2 = 0
        if idXmask >= row_size:
            idXmask = row_size - 1
        if idXmask2 >= row_size:
            idXmask2 = row_size - 1

        self.start_colision(dt)

        y = idYmask
        while y <= idYmask2:
            x = idXmask
            while x <= idXmask2:
                t = TiledMap.maskVector[y][x]
                if t.get_id() != 0:
                    self._colision_rect_left_right(x, y, t.get_map_colision_x(),
                                                    t.get_map_colision_y(),
                                                    float(t.get_colision_width()),
                                                    float(t.get_colision_height()), dt)
                    self._colision_rect_down_up(x, y, t.get_map_colision_x(),
                                                t.get_map_colision_y(),
                                                float(t.get_colision_width()),
                                                float(t.get_colision_height()), dt)
                x += 1
            y += 1

    # --- colisionOnSprites ---
    def colision_on_sprites(self, dt, id_):
        from .tiled_map import TiledMap
        self.action_start_colsion_on_sprite(dt)
        for i in range(len(TiledMap.spritesVector)):
            s = TiledMap.spritesVector[i]
            if s is not self:
                self._colision_rect_left_right_on_sprite(
                    s, s.get_map_colision_x_sprite(), s.get_map_colision_y_sprite(),
                    s.get_colision_width_sprite(), s.get_colision_height_sprite())
                self._colision_rect_down_up_sprite_int(
                    s, s.get_map_colision_x_sprite(), s.get_map_colision_y_sprite(),
                    s.get_colision_width_sprite(), s.get_colision_height_sprite())
        for i in range(len(TiledMap.spritesVectorErasable)):
            s = TiledMap.spritesVectorErasable[i]
            if s is not self:
                self._colision_rect_left_right_on_sprite(
                    s, s.get_map_colision_x_sprite(), s.get_map_colision_y_sprite(),
                    s.get_colision_width_sprite(), s.get_colision_height_sprite())
                self._colision_rect_down_up_sprite_int(
                    s, s.get_map_colision_x_sprite(), s.get_map_colision_y_sprite(),
                    s.get_colision_width_sprite(), s.get_colision_height_sprite())

    # --- colisionRectLeftRight(IIFFFFI) ---
    def _colision_rect_left_right(self, x, y, brick_x, brick_y, brick_w, brick_h, dt):
        from .tiled_map import TiledMap
        # vertical overlap?
        if not (self.get_map_colision_y() + self.colisionH > brick_y
                and self.get_map_colision_y() < brick_y + brick_h):
            return False
        # crossing into the brick from the left?
        if (self.get_map_colision_x() + self.colisionW >= brick_x
                and self.get_map_colision_x() + self.colisionW <= brick_x + brick_w):
            tid = TiledMap.maskVector[y][x].get_id()
            self.action_colison_right(tid, dt, x, y)
            return True
        if (self.get_map_colision_x() + self.colisionW + self.destX >= brick_x
                and self.get_old_map_colision_x() + self.colisionW <= brick_x):
            tid = TiledMap.maskVector[y][x].get_id()
            self.action_colison_right(tid, dt, x, y)
            return True
        if (self.get_map_colision_x() >= brick_x
                and self.get_map_colision_x() <= brick_x + brick_w):
            tid = TiledMap.maskVector[y][x].get_id()
            self.action_colison_left(tid, dt, x, y)
            return True
        if (self.get_map_colision_x() + self.destX <= brick_x + brick_w
                and self.get_old_map_colision_x() >= brick_x + brick_w):
            tid = TiledMap.maskVector[y][x].get_id()
            self.action_colison_left(tid, dt, x, y)
            return True
        return False

    # --- colisionRectDownUp(IIFFFFI) ---
    def _colision_rect_down_up(self, x, y, brick_x, brick_y, brick_w, brick_h, dt):
        from .tiled_map import TiledMap
        # horizontal overlap?
        if not (self.get_map_colision_x() + self.colisionW >= brick_x
                and self.get_map_colision_x() <= brick_x + brick_w):
            return False
        # feet at brick top?
        if (self.get_map_colision_y() + self.colisionH >= brick_y
                and self.get_map_colision_y() + self.colisionH <= brick_y + brick_h):
            tid = TiledMap.maskVector[y][x].get_id()
            self.action_colision_down(tid, dt, x, y)
        # was falling through the top this frame?
        if (self.get_map_colision_y() + self.colisionH + self.destY >= brick_y
                and self.get_old_map_colision_y() + self.colisionH <= brick_y):
            tid = TiledMap.maskVector[y][x].get_id()
            self.action_colision_down_floor(tid, dt, x, y)
        # head at brick bottom?
        if (self.get_map_colision_y() < brick_y + brick_h
                and self.get_map_colision_y() > brick_y):
            tid = TiledMap.maskVector[y][x].get_id()
            self.action_colision_up(tid, dt, x, y)
        if (self.get_map_colision_y() + self.destY < brick_y + brick_h
                and self.get_old_map_colision_y() >= brick_y + brick_h):
            tid = TiledMap.maskVector[y][x].get_id()
            self.action_colision_up(tid, dt, x, y)
        return True

    # --- colisionRectLeftRightOnSprite(Sprite;FFFF)I ---
    def _colision_rect_left_right_on_sprite(self, s, brick_x, brick_y, brick_w, brick_h):
        # vertical overlap? (0 = no -> result 0)
        if not (self.get_map_colision_y() + self.colisionH >= brick_y
                and self.get_map_colision_y() <= brick_y + brick_h):
            # destY moving-away check (else branch of original)
            if (self.get_map_colision_y() + self.colisionH + self.destY < brick_y
                    or self.get_map_colision_y() + self.destY > brick_y):
                return 0xB
            return 0
        # right side touch?
        if (self.get_map_colision_x() + self.colisionW >= brick_x
                and self.get_map_colision_x() + self.colisionW <= brick_x + brick_w / 2.0):
            self.action_colison_on_sprite(s, 1)
            return 1
        if (self.get_map_colision_x() + self.colisionW + self.destX >= brick_x
                and self.get_old_map_colision_x() + self.colisionW <= brick_x):
            self.action_colison_on_sprite(s, 1)
            return 1
        # left side touch?
        if (self.get_map_colision_x() <= brick_x + brick_w / 2.0
                and self.get_map_colision_x() >= brick_x):
            self.action_colison_on_sprite(s, 2)
            return 2
        if (self.get_map_colision_x() + self.destX <= brick_x + brick_w
                and self.get_old_map_colision_x() >= brick_x):
            self.action_colison_on_sprite(s, 2)
            return 2
        return 0xB

    # --- colisionRectDownUpSpriteInt(Sprite;FFFF)I ---
    def _colision_rect_down_up_sprite_int(self, s, brick_x, brick_y, brick_w, brick_h):
        # horizontal overlap?
        if not (self.get_map_colision_x() + self.colisionW >= brick_x
                and self.get_map_colision_x() <= brick_x + brick_w):
            return 0
        # feet on top?
        if (self.get_map_colision_y() + self.colisionH >= brick_y
                and self.get_map_colision_y() + self.colisionH <= brick_y + brick_h):
            self.action_colison_on_sprite(s, 3)
            return 3
        # fell onto it this frame?
        if (self.get_map_colision_y() + self.colisionH + self.destY >= brick_y
                and self.get_old_map_colision_y() + self.colisionH <= brick_y):
            self.action_colison_on_sprite(s, 3)
            return 3
        # head hit from below?
        if (self.get_map_colision_y() >= brick_y
                and self.get_map_colision_y() <= brick_y + brick_h):
            self.action_colison_on_sprite(s, 4)
            return 4
        if (self.get_map_colision_y() + self.destY <= brick_y + brick_h
                and self.get_old_map_colision_y() >= brick_y + brick_h):
            self.action_colison_on_sprite(s, 3)
            return 3
        return 0xC


class SpriteColisionAction(SpriteColision):
    """Physics/action base: gravity/jump integrators + touchAction dispatch."""

    def __init__(self, theid, posx, posy, id_in_vector, id_static):
        super().__init__(theid, posx, posy, id_in_vector, id_static)
        self.g = 25.0
        self.a = 25.0
        self.gw = 7.0
        self.dystansJump = 0
        self.move_speed = 0
        self.colsionPlatform = None
        self.touchXdown = None
        self.touchYdown = None
        self.jumpSprite = None
        self.skillLader = False
        self.laderNow = False
        self.skillLaderDown = False
        self.colisionOnFloor = False
        self.colisionOnCeiling = False
        self.skillJump = False
        self.slope = False
        self.slopeStart = False
        self.standRight = True
        self.catcher = False
        self.standLeft = False
        self.clickedUp = False
        self.colisionOnCzainik = False
        self.colisionOnPlatform = False
        self.colisionOnRobot = False
        self.changeY = False
        self.plywa = False
        self.plywag = False
        self.nurkowanie = False
        self.iscCatch = False
        self.amortyzation = False
        self.jumpPower = False
        self.laderNowDown = False
        self.set = False
        self.pushBox = False
        self.jumpVal = 0.0
        self.jumpMn = 1.0
        self.ff = 1.8
        self.obYJ = 0.0
        self.blockTouch = False
        self.blockTouchJajko = False
        self.startSpada = True
        self.time = 0
        self.no_x = False
        self.no_xdw = False
        self.no_xup = False
        self.OnFloor = False

    # --- SpriteColisionAction.gravitation(II) ---
    def gravitation(self, dt, id_):
        from .tiled_map import TiledMap
        from .game_manager import GameManager
        if self.life > 0:
            # falling allowed?
            can_fall = not (self.skillLader or self.skillLaderDown) \
                and not self.startJumping and not self.colisionOnPlatform \
                and not self.colisionOnFloor and not self.plywag and not self.iscCatch
            if can_fall:
                if self.startSpada:
                    self.obYJ = self.oby + self.destY
                    self.startSpada = False
                self.OnFloor = False
                if self.plywa or self.nurkowanie:
                    self.ff = 0.4
                    self.a = self.gw
                else:
                    self.ff = 1.8
                self.laderNow = False
                self.laderNowDown = False
                # a += a*ff*dt/100 ; destY += a*dt/100
                self.a = self.a + self.a * self.ff * dt / 100.0
                self.destY = self.destY + self.a * dt / 100.0
            else:
                self.a = self.g
                self.OnFloor = True
                self.gravitational_death()
                self.sumaSpadania = 0.0
                self.startSpada = True
        else:
            # dead: a += 2*a*dt/100 ; destY += a*dt/100
            self.a = self.a + 2.0 * self.a * dt / 100.0
            self.destY = self.destY + self.a * dt / 100.0

    def gravitational_death(self):
        pass

    # --- SpriteColisionAction.jump(II) ---
    def jump_physics(self, dt, id_):
        from .game_manager import GameManager
        if self.skillJump and not self.nojump:
            if not self.startJump:
                self.obYJ = self.oby + self.destY
                self.startJump = True
            self.laderNow = False
            self.laderNowDown = False
            # dystansJump += jump*dt/100 ; destY -= jump*dt/100
            self.dystansJump = int(self.dystansJump + self.jumpVal * dt / 100.0)
            self.destY = self.destY - self.jumpVal * dt / 100.0
            # jump -= 6.5*speedFactor*dt/100
            self.jumpVal = self.jumpVal - (6.5 * GameManager.speedFactor * dt / 100.0)
            if self.destY >= 0 and not self.set:
                self.obYJ = self.oby + self.destY
                self.set = True
            if self.destY > 0 and (self.colisionOnFloor or self.colisionOnCeiling):
                self.jumpVal = 0.0
            if self.jumpVal < 5.0:
                self.skillJump = False
                self.dystansJump = 0
                self.jumpVal = 0.0
        else:
            self.set = False
            self.startJump = False

    # --- updateAction: touchAction dispatch (packed-switch) ---
    def update_action(self, dt, id_):
        from .tiled_map import TiledMap
        if TiledMap.actualIdPlayer == self.theid and not TiledMap.pauseAction \
                and not self.blockTouch and not self.blockTouchJajko:
            act = TiledMap.touchAction
            if act == 2:      # RIGHT
                self.destX += self.move_speed * dt // 100
                self.action_right(dt)
            elif act == 6:    # UP_RIGHT
                if not self.no_xup:
                    self.destX += self.move_speed * dt // 100
                    self.action_right(dt)
                self.action_up(dt)
            elif act == 4:    # UP
                self.action_up(dt)
            elif act == 7:    # UP_LEFT
                if not self.no_xup:
                    self.destX -= self.move_speed * dt // 100
                    self.action_left(dt)
                self.action_up(dt)
            elif act == 1:    # LEFT
                self.destX -= self.move_speed * dt // 100
                self.action_left(dt)
            elif act == 8:    # DOWN_LEFT
                self.destX -= self.move_speed * dt // 100
                self.action_left(dt)
            elif act == 3:    # DOWN
                self.action_down(dt)
            elif act == 9:    # DOWN_RIGHT
                self.destX += self.move_speed * dt // 100
                self.action_right(dt)
            elif act == 5:    # ENTER
                self.action_enter(dt)
            elif act == 0xA:  # FIRE
                self.action_fire(dt)
            elif act == 0:    # NONE
                self.action_none(dt)
                self.mesage_none(dt)
        else:
            self.action_none(dt)

        if self.blockTouchJajko:
            self.time += dt
            if self.time > 0xBB8:  # 3000 ms
                self.blockTouchJajko = False
                self.time = 0

    # action hooks (overridden by Serce/Rozum)
    def action_down(self, dt):
        pass

    def action_enter(self, dt):
        pass

    def action_fire(self, dt):
        pass

    def action_left(self, dt):
        pass

    def action_none(self, dt):
        pass

    def action_right(self, dt):
        pass

    def action_up(self, dt):
        pass

    def mesage_none(self, dt):
        pass

    # --- setXYonanySprite: ride platforms ---
    def set_x_y_on_any_sprite(self, dt, id_):
        if self.colisionOnPlatform or self.colisionOnRobot:
            s = self.colsionPlatform
            if s is not None:
                self.destX += s.get_desty_x()
                self.destY += s.get_desty_y()

    # --- colisionOnCanvasAndMoveMap + setnextObX ---
    def colision_on_canvas_and_move_map(self, dt, id_):
        self.changeY = False
        # setnextObX
        self.obx = self.obx + self.destX
        if self.destY > 0:
            if self.colisionOnFloor or self.skillLaderDown:
                self.changeY = True
        elif self.destY < 0:
            if self.colisionOnCeiling or self.skillLader:
                self.changeY = True
        if self.colisionOnPlatform:
            self.changeY = True
        if self.changeY:
            self.change_y_hook(dt)
            self._change_y(dt)

    def _change_y(self, dt):
        """changeY(I): move oby by destY; camera follows the active player."""
        from .tiled_map import TiledMap
        self.oby = self.oby + self.destY
        if TiledMap.actualIdPlayer == self.theid:
            TiledMap.pyM += self.destY

    def change_y_hook(self, dt):
        # subclasses override (e.g. in-water movement)
        pass

    # hook for subclass gravity variants
    startJumping = False
