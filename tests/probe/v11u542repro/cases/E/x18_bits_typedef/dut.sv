module dut (input logic [7:0] a, output logic [7:0] b);
  typedef struct packed { logic [2:0] x; logic [3:0] y; } s_t;
  logic [$bits(s_t):0] w;
  assign w = a;
  assign b = w;
endmodule
