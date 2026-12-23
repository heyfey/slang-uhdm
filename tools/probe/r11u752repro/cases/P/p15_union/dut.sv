package pk;
  typedef logic [3:0] mubi_t;
endpackage
module top import pk::*; (input logic [3:0] a, output logic [3:0] o);
  typedef union packed {
    logic [3:0] v;
    mubi_t m;
  } u_t;
  u_t q;
  assign q.v = a;
  assign o = q.m;
endmodule
