// clsParentedPkgStructBinds790, residue (STRICT_NOTEQUAL actual, base and verified alike):
// acc[i0].payload[...] whose base is a package function's FORMAL, read in a second-level
// importer's copy (b reaches up only through a), a class in the module: golden binds the
// member, ours leaves it unbound (another cause in law 478's ground; the same without the class)
package up;
  typedef struct {
    int kind;
    bit [31:0] payload;
  } rec_t;
  virtual class Pol;
    pure virtual function void order(ref rec_t q[$]);
  endclass
  function automatic int h(ref rec_t acc[$]);
    int s;
    foreach (acc[i0])
      s += acc[i0].payload[i0+:4];
    return s;
  endfunction
endpackage
package a;
  import up::*;
endpackage
package b;
  import a::*;
endpackage
module top;
  import b::*;
  class Loc;
    int x;
  endclass
  Loc t;
endmodule
