// phantomKeepsImportUnderNamedParent643: grid PS p31_struct_cfg_parent_unnamed_ctl
package cfg_pkg;
  typedef struct packed { int unsigned XLEN; bit RVH; } cfg_t;
  localparam cfg_t Cfg = '{XLEN: 64, RVH: 1'b0};
endpackage
module mid import cfg_pkg::*; #(parameter cfg_t Cfg = '{XLEN: 32, RVH: 1'b1}) (
    input logic clk_i, input logic [7:0] d_i, output logic [7:0] q);
  always_ff @(posedge clk_i) if (Cfg.RVH) q <= d_i; else q <= ~d_i;
endmodule
module dut #(parameter int X = 7) (input logic clk_i, input logic [7:0] d_i, output logic [7:0] q);
  mid u_mid (.clk_i, .d_i, .q);
endmodule
