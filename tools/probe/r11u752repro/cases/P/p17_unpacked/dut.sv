package pk;
  typedef logic [3:0] mubi_t;
endpackage
module top import pk::*; (input logic [3:0] a, output logic [3:0] o);
  typedef struct {
    logic  v;
    mubi_t m;
  } s_t;
  s_t q;
  assign q.m = a;
  assign q.v = 1'b1;
  assign o = q.m;
endmodule
