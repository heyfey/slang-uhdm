module sub (input x, output y);
  assign y = x;
endmodule
module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  sub ua [n_p-1:0] (.x(a), .y(o));
  assign p = a;
endgenerate
endmodule
module top; endmodule
