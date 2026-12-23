// v11u506 VC/c16_func_arg: attack grid of pass 506 (c16_func_arg).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic clk, input logic [15:0] a, input logic [15:0] b, input logic s, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x); return x + 1; endfunction
  assign o = f(W'(a));
endmodule
