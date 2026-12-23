module sub #(parameter w = 1) (input [w-1:0] x, output [w-1:0] y);
  assign y = x;
endmodule
module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  sub #(.w(n_p)) u0 (.x(a), .y(o));
  sub #(.w(n_p)) u1 (.x(a), .y(p));
endgenerate
endmodule
module top; endmodule
