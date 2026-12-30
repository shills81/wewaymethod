"""The loss-splitting attack on a swarm of exact WE Way choosers. Drafted by Claude (AI). A numeric check, not a Lean proof.
Uses fake_reveal_iff from WEWayKeyShare2: send iff (1-a)*((1-p)*g + p*l) <= a*(1-p), where l is the loss each agent counts.
If the total loss L is split over n agents, l = L/n. At a = 1/2 (g < 1) agents then send once n >= p*L/((1-p)*(1-g)).
"""
from fractions import Fraction as F
def sends(a, p, g, l):                     # straight from the payoff definitions revealF and withholdF
    return (1 - a) * ((1 - p) * (1 + g)) <= (1 - a) * ((1 - p) - p * l) + a * (1 - p)
bad = tot = 0
for p in (F(1, 20), F(1, 5), F(1, 2), F(4, 5)):
    for g in (F(0), F(1, 4), F(1, 2), F(3, 4)):
        for L in (F(1), F(4), F(10), F(50)):
            for n in range(1, 201):
                tot += 1; bad += sends(F(1, 2), p, g, L / n) != (n >= p * L / ((1 - p) * (1 - g)))
print(f"{tot} cases, {bad} mismatches with n >= pL/((1-p)(1-g))")
p, g, L = F(1, 5), F(1, 2), F(10)
print("example p=1/5, g=1/2, L=10: split loss, 50/50 agents send at n =", [n for n in range(1, 11) if sends(F(1, 2), p, g, L / n)],
      "| each counts the whole loss, sends:", sends(F(1, 2), p, g, L))
