// § clsParentedPkgStructBinds790
// a plain member read acc[i0].payload (no select), a class in the module
package lib;
  typedef struct {
    int kind;
    bit [31:0] payload;
  } rec_t;
  virtual class Pol;
    pure virtual function void order(ref rec_t q[$]);
  endclass
  class Eng;
    Pol pol;
    extern function int f();
  endclass
  function int Eng::f();
    rec_t acc[$];
    int s;
    if (pol != null) pol.order(acc);
    foreach (acc[i0])
      s += acc[i0].payload;
    return s;
  endfunction
endpackage
package user;
  import lib::*;
endpackage
module top;
  import user::*;
  class Loc;
    int x;
  endclass
  Loc t;
endmodule
