typedef struct packed { logic [3:0] a; logic [3:0] b; } l2_t;
module sub (input logic [3:0] x, input logic [3:0] y, output l2_t o);
  assign o = l2_t'{b: y, a: x};
endmodule
module dut (input logic [3:0] x, output l2_t o1, output l2_t o2);
  sub u1(.x(x), .y(4'd3), .o(o1));
  sub u2(.x(~x), .y(x), .o(o2));
endmodule
