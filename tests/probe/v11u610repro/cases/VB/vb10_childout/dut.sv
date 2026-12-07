typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
module src(input logic [7:0] x, output s_t q [2]); assign q[0] = x; assign q[1] = x; endmodule
module dut(input logic [7:0] x, output logic [7:0] o);
  s_t n [2];
  src u (.x(x), .q(n));
  assign o = n[1];
endmodule
