"""Animation — port of engine/sprite/Animation.smali.

Frame strip playback driven by elapsed ms. getNextId/getBackId walk the list,
looping unless end=True. The (od, doo) variant indexes with an offset window.
"""


class Animation:
    def __init__(self, array_anim, freq):
        self.time = 0
        self.actualFrame = 0
        self.arrayAnim = array_anim
        self.freq = freq

    def get_actula_frame(self):
        return self.actualFrame

    def get_arra_anim(self):
        return self.arrayAnim

    def set_freq(self, i):
        self.freq = i

    def get_frame(self, idx):
        return self.arrayAnim[idx]

    def reset(self):
        self.actualFrame = 0

    def reset_back(self):
        self.actualFrame = len(self.arrayAnim)

    def reset_back_minus(self):
        self.actualFrame = len(self.arrayAnim) - 1

    def get_next_id(self, elapsed_time, end):
        if self.time + elapsed_time >= self.freq:
            self.time = 0
            if self.actualFrame + 1 < len(self.arrayAnim):
                self.actualFrame += 1
            else:
                if not end:
                    self.actualFrame = 0
        else:
            self.time += elapsed_time
        return self.arrayAnim[self.actualFrame]

    def get_back_id(self, elapsed_time, end):
        if self.time + elapsed_time >= self.freq:
            self.time = 0
            if self.actualFrame - 1 >= 0:
                self.actualFrame -= 1
            else:
                if not end:
                    self.actualFrame = len(self.arrayAnim) - 1
        else:
            self.time += elapsed_time
        return self.arrayAnim[self.actualFrame]

    def get_next_id_od(self, elapsed_time, end, od, doo):
        """getNextId(IZII): frames windowed [od, doo)."""
        if self.time + elapsed_time >= self.freq:
            self.time = 0
            if self.actualFrame + 1 + od < doo:
                self.actualFrame += 1
            else:
                if not end:
                    self.actualFrame = 0
        else:
            self.time += elapsed_time
        return self.arrayAnim[self.actualFrame + od]
