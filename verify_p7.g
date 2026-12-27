# Kourovka 15.95, p = 7.  Run:  gap -q verify_p7.g
# U = < a, g | a^49, u^7 (u in outside), d^7 (d in derived) >.
# Every word in "outside" has g-exponent sum not divisible by 7; every word in
# "derived" has both exponent sums 0, so it lies in the derived subgroup.
# The script checks this, computes the largest 7-quotient of class <= 10,
# and tests whether a^7 is central.
p := 7;; maxclass := 10;;
F := FreeGroup("a","g");; a := F.1;; g := F.2;;
outside := [
  g,
  g*a,
  g*a^2,
  g*a^3,
  g*a^4,
  g*a^5,
  g*a^6,
  g*a^2*g^-1*a^-2*g^-1*a*g^2*a,
  g^4*a*g^-4*a^-1*g*a*g^3*a,
  g*a^3*g^-2*a^-1*g^-1*a^2*g^2*a^-1*g,
  g^5*a^3,
  g*a*g^3*a^-1*g^-3*a^-1*g^2*a*g*a,
  g^4*a^3,
  g^3*a*g*a^-1*g*a^2,
  g^2*a^3,
  g^4*a^2*g^-2*a*g^2,
  g^3*a^4,
  g^6*a^-2*g*a*g^-1*a,
  g^2*a^-1*g^-1*a*g^4,
  g^4*a^4,
  g^3*a^-2*g^-2*a*g*a^-1*g*a^2,
  g*a^-2*g*a^2*g,
  g^3*a^4*g^-5*a^-1*g^2*a*g^3*a*g^-1*a^-1*g^-1*a^-1*g*a^2*g*a^-1*g^-1*a^-2*g^-1*a*g^2*a^2,
  g^6*a^3*g^-1*a^-1*g*a*g^-1*a^-1*g*a,
  g^3*a^3*g^-2*a^-1*g*a*g*a^2,
  g^3*a^5,
  g^2*a^2*g^-1*a^-2*g^-1*a*g*a*g*a^-1*g^-4*a^-3*g^-1*a^2*g^2*a*g^3*a^-1*g^-3*a^-1*g*a*g^2*a^2];;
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
  if s = prev then stop := true; Print("The 7-quotient is complete: every finite 7-quotient has order dividing ",p,"^",s,".\n"); fi;
  prev := s;; c := c+1;;
od;
QUIT;
