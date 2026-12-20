package pk;
  typedef logic [3:0] mubi_t;
endpackage
module top import pk::*; (input logic [4:0] a, output logic [3:0] o);
  typedef struct packed {
    logic  v;
    mubi_t m;
  } s_t;
  s_t q;
  assign q = s_t'(a);
  assign o = q.m;
endmodule
