package up;
  typedef struct {
    int kind;
    bit [63:0] data;
  } op_t;
  typedef struct packed {
    logic [7:0] lo;
    logic [7:0] hi;
  } pk_t;
  virtual class P;
    pure virtual function void order(ref op_t q[$]);
    pure virtual function int peek(pk_t v);
  endclass
  class M;
    P policy;
    extern task f();
    extern function int g(pk_t v);
  endclass
  task M::f();
    op_t acc[$];
    byte p[$];
    if (policy != null) policy.order(acc);
    foreach (acc[i0])
      for (int i1 = 0; i1 < 2; i1++)
        p.push_back(acc[i0].data[i1*8+:8]);
  endtask
  function int M::g(pk_t v);
    return v.hi[3:0] + v.lo[7-:4];
  endfunction
endpackage
package b;
  import up::*;
endpackage
class U extends up::P;
  function void order(ref up::op_t q[$]);
  endfunction
  function int peek(up::pk_t v);
    return v.lo[1:0];
  endfunction
endclass
interface ifc;
  import b::*;
  class I;
    typedef struct { int a; bit [15:0] d; } loc_t;
    loc_t l;
    function int rd();
      return l.d[7:0];
    endfunction
  endclass
endinterface
module top;
  import b::*;
  ifc u();
  U x;
endmodule
