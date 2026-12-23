// v11u506 VC/c27_named_begin_fn: attack grid of pass 506 (c27_named_begin_fn).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic clk, input logic [15:0] a, input logic [15:0] b, input logic s, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x); begin : bb return W'(x); end endfunction
  assign o = f(a);
endmodule
