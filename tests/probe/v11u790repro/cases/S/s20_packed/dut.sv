// § clsParentedPkgStructBinds790
// a packed package struct, a pure virtual formal, a class in the module
package lib;
  typedef struct packed {
    logic [7:0] kind;
    logic [31:0] payload;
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
      s += acc[i0].payload[15:8];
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
