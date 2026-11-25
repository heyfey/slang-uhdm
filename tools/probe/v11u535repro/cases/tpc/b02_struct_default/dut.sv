typedef struct packed { logic [3:0] a; logic [2:0] b; } s_t;
module sub #(parameter type T = s_t) (input logic [31:0] a, output T y);
  assign y = T'(a);
endmodule
module dut(input logic [31:0] a, output s_t y0, output logic [15:0] y1);
  sub u0(.a(a), .y(y0));
  sub #(.T(logic [15:0])) u1(.a(a), .y(y1));
endmodule
