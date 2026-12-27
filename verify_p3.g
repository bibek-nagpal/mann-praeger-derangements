# Kourovka 15.95, p = 3.  Run:  gap -q verify_p3.g
# U = < a, g | a^9, u^3 (u in outside), d^3 (d in derived) >.
# Every word in "outside" has g-exponent sum not divisible by 3; every word in
# "derived" has both exponent sums 0, so it lies in the derived subgroup.
# The script checks this, computes the largest 3-quotient of class <= 6,
# and tests whether a^3 is central.
p := 3;; maxclass := 6;;
F := FreeGroup("a","g");; a := F.1;; g := F.2;;
outside := [
  g,
  g*a,
  g*a^2];;
derived := [
  a^-1*g^-1*a*g];;
if not ForAll(outside, u -> ExponentSumWord(u,g) mod p <> 0) then Error("bad outside word"); fi;
if not ForAll(derived, d -> ExponentSumWord(d,g) = 0 and ExponentSumWord(d,a) = 0) then Error("bad derived word"); fi;
rels := Concatenation([a^(p^2)], List(outside,u->u^p), List(derived,d->d^p));;
prev := 0;; c := 1;; stop := false;;
while not stop and c <= maxclass do
  e := EpimorphismQuotientSystem(PQuotient(F/rels, p, c, 3000));;
  P := Image(e);; x := Image(e,Source(e).1);; y := Image(e,Source(e).2);;
  s := LogInt(Size(P),p);;
  Print("class ",c,": order ",p,"^",s,", order of a ",Order(x),", [a^",p,",g] = 1: ",IsOne(Comm(x^p,y)),"\n");
  if s = prev then stop := true; Print("The 3-quotient is complete: every finite 3-quotient has order dividing ",p,"^",s,".\n"); fi;
  prev := s;; c := c+1;;
od;
QUIT;
