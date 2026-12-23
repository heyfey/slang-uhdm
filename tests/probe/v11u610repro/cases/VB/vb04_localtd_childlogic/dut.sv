module sub(input logic [7:0] p [2], output logic [7:0] o); assign o = p[0]; endmodule
module dut(input logic [7:0] x, output logic [7:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  s_t n [2];
  assign n[0] = x; assign n[1] = x;
  sub u (.p(n), .o(o));
endmodule
