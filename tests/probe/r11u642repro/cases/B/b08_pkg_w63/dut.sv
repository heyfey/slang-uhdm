package p;
  localparam int K = 9;
  typedef struct packed { logic [62:0] x; logic [62:0] y; } s_t;
  localparam s_t P = '{x: 63'(64'hFFFF_FFFF_FFFF_FFFF), y: 63'(3)};
endpackage
module dut (input logic a, output logic [62:0] b);
  assign b = a ? p::P.x : p::P.y;
endmodule
