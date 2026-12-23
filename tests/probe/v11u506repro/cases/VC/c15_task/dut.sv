// v11u506 VC/c15_task: attack grid of pass 506 (c15_task).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic clk, input logic [15:0] a, input logic [15:0] b, input logic s, output logic [15:0] o);
  task automatic t(output logic [15:0] r); r = W'(a); endtask
  always_comb t(o);
endmodule
