package pk;
  typedef logic [3:0] mubi_t;
endpackage
module top import pk::*; (input logic [3:0] a, output logic [3:0] o);
  typedef struct packed {
    logic  v;
    mubi_t m;
  } s_t;
  localparam s_t P = '{v: 1'b1, m: 4'h5};
  assign o = a ^ P.m;
endmodule
