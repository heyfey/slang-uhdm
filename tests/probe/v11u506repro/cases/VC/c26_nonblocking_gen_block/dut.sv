// v11u506 VC/c26_nonblocking_gen_block: attack grid of pass 506 (c26_nonblocking_gen_block).
// The grid and its README: tools/probe/v11u506repro/README.md.
module dut #(parameter int W = 8) (input logic clk, input logic [15:0] a, input logic [15:0] b, input logic s, output logic [15:0] o);
  always_ff @(posedge clk) begin : blk o <= W'(a); end
endmodule
