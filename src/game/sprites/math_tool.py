"""MathTool — port of engine/sprite/match/MathTool.smali.

Integer fixed-point math for the Wyrzutnia (ejection machine) bonus game.
sin() uses the 19-entry SINUS_90 lookup (0..1000 scale) with binary search
and linear interpolation; sqrt() finds s with the exact original loop
condition (s+1)*(s+2) <= n*100. All results are ints, truncating semantics
kept via // and tdiv.
"""
import random
import time


def tdiv(a, b):
    """Truncating integer division (Java div-int)."""
    q = abs(a) // abs(b)
    return -q if (a < 0) != (b < 0) else q


# SINUS_90[0] is unset in the smali (index 0 never written, reads as 0)
SINUS_90 = [0,
           0x57, 0xae, 0x103, 0x156, 0x1a7, 0x1f4, 0x23e, 0x283, 0x2c3,
           0x2fe, 0x333, 0x362, 0x38a, 0x3ac, 0x3c6, 0x3d9, 0x3e4, 0x3e8]

RAND = random.Random()
RAND.seed(int(time.time() * 1000))


class MathTool:
    # port of MathTool.<clinit>: SINUS_90 table + RAND seeded with currentTimeMillis

    # port of MathTool.sin(I)I
    @staticmethod
    def sin(degree):
        if degree < 0:
            # neg-int p0 -> sin(-degree) -> negate
            return -MathTool.sin(-degree)
        if degree >= 0x168:      # 360
            return MathTool.sin(degree % 0x168)
        if degree >= 0xB4:       # 180
            return -MathTool.sin(degree - 0xB4)
        if degree > 0x5A:       # 90
            return MathTool.sin(0x5A - (degree - 0x5A))
        if degree == 0x5A:
            return 0x3E8        # 1000

        # binary search over the table
        step = tdiv(0x5A, len(SINUS_90)) + 1
        minn = 0
        maxn = len(SINUS_90) - 1
        n = len(SINUS_90) // 2
        while True:
            # cond_6: n*step <= degree < (n+1)*step
            if n * step <= degree and (n + 1) * step > degree:
                val = SINUS_90[n]
                if degree == step * n:
                    return val
                scope = SINUS_90[n + 1] - SINUS_90[n]
                mod = degree % step
                val = val + tdiv(mod * scope, step)
                return val
            if n * step > degree:
                # cond_7: halve the window toward lower half
                v = tdiv(minn + maxn, 2) - minn
                maxn = maxn - v
                n = tdiv(minn + maxn, 2)
            else:
                # cond_8 loop: (n+1)*step <= degree -> move up
                while (n + 1) * step <= degree:
                    v = tdiv(minn + maxn, 2) - minn
                    minn = minn + v
                    n = tdiv(minn + maxn, 2)

    # port of MathTool.cos(I)I
    @staticmethod
    def cos(degree):
        return MathTool.sin(degree + 0x5A)

    # port of MathTool.pow(II)I
    @staticmethod
    def pow(x, to_pow):
        temp = 1
        for _i in range(to_pow):
            temp = temp * x
        return temp

    # port of MathTool.getInc(III)I
    @staticmethod
    def get_inc(from_, to, divider):
        inc = 0
        if from_ == to:
            return 0
        diff = to - from_
        abs_ = abs(diff)
        while abs_ >= divider:
            if abs_ < 3:
                # .line 97: inc = to - from_  (NOTE: uses raw diff, then returns)
                return to - from_
            divider = divider // 2
        inc = tdiv(diff, divider)
        if inc == 0:
            return 1 if diff > 0 else -1
        return inc

    # port of MathTool.getPos(III)I
    @staticmethod
    def get_pos(tt, total_t, a):
        y = 0
        # t = ((tt*4 - totalT)/4)/5
        t = tdiv(tdiv(tt * 4 - total_t, 4), 5)
        T = total_t // 5     # div-int/lit8 -> truncation toward zero
        if tt * 2 < total_t:
            # y = (a*8*t*t) / (T*T)
            y = tdiv(a * 8 * t * t, T * T)
            return y
        aN = t * 2 - T
        aD = T
        # y = (a*T*T - 2*a*aN*aN) / (aD*aD)
        y = tdiv(a * T * T - 2 * a * aN * aN, aD * aD)
        return y

    # port of MathTool.sgn(I)I
    @staticmethod
    def sgn(a):
        return -1 if a < 0 else 1

    # port of MathTool.sqrt(I)I
    @staticmethod
    def sqrt(n):
        s = -1
        while not ((s + 1) * (s + 2) > n * 0x64):
            s += 1
        return s
