// K3: a class extends a class declared in a package that is not imported
package p;
  class bar;
  endclass
endpackage
class c extends bar;
  int x;
endclass
