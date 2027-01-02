// landing 886 z04: a stub beside a defined child with the same actuals, and a stub whose actuals are nets only
module known #(parameter integer P = 1) (input [7:0] cfg, input [3:0] m, input clk, input d, output q);
  assign q = d ^ cfg[P] ^ m[0];
endmodule
module dut #(parameter [7:0] CFG = 8'h3C, parameter integer SEL = 2) (input clk, input d, output q0, output q1, output q2);
  localparam [7:0] CFG_REG = CFG;
  localparam [3:0] M_REG = SEL;
  wire n;
  known #(.P(SEL)) K_INST (.cfg(CFG_REG), .m(M_REG), .clk(clk), .d(d), .q(q0));
  generate
    nodef_k S_INST (.cfg(CFG_REG), .m(M_REG), .clk(clk), .d(d), .q(q1));
  endgenerate
  nodef_n N_INST (.clk(clk), .d(d), .n(n), .q(q2));
endmodule
