package pk;
  typedef logic [3:0] mubi_t;
endpackage
interface ifc;
  import pk::*;
  typedef struct packed {
    logic  v;
    mubi_t m;
  } s_t;
  s_t q;
endinterface
module top (input logic [3:0] a, output logic [3:0] o);
  ifc i0();
  assign i0.q = '{v: 1'b1, m: a};
  assign o = i0.q.m;
endmodule
