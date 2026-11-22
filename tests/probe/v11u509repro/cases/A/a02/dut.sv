module dut #(parameter n_p = 2) (input [n_p-1:0] a, input c, input clk, output [n_p-1:0] o, output [n_p-1:0] p);
generate
  function automatic logic [n_p-1:0] inv(input logic [n_p-1:0] x); return ~x; endfunction
  assign o = inv(a);
endgenerate
endmodule
module top; endmodule
