// v11u506 VC/c17_func_local_var: attack grid of pass 506 (c17_func_local_var).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic clk, input logic [15:0] a, input logic [15:0] b, input logic s, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x); logic [15:0] t; t = W'(x); return t; endfunction
  assign o = f(a);
endmodule
