// K3: a class extends a class a declared package declares (the base: the extends is written)
package p;
  class bar;
  endclass
endpackage
class c extends p::bar;
  int x;
endclass
