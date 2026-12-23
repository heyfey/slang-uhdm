package pk;
  typedef logic [3:0] mubi_t;
endpackage
module top import pk::*; (input logic [7:0] a, output logic [7:0] o);
  typedef struct packed {
    logic  v;
    mubi_t [1:0] m;
  } s_t;
  s_t q;
  assign q = '{v: 1'b1, m: a};
  assign o = q.m;
endmodule
