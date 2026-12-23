package p;
  localparam int K = 9;
  typedef struct packed { logic [63:0] x; logic [63:0] y; } s_t;
  localparam s_t P = '{x: 64'(64'hFFFF_FFFF_FFFF_FFFF), y: 64'(3)};
endpackage
module dut (input logic a, output logic [63:0] b);
  assign b = a ? p::P.x : p::P.y;
endmodule
