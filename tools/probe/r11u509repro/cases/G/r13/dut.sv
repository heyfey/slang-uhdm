module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  assign o = a;
  sub u(.x(a[0]));
endgenerate
  assign p = a;
endmodule
module sub(input x);
endmodule
module top; endmodule
