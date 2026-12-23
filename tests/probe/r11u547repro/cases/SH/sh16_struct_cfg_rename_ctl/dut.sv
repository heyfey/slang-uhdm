// control for § ownParamDropsImportCopy547: sh08 with the own parameter renamed (no shadow)
package cfg_pkg;
  typedef struct packed { int unsigned XLEN; bit RVH; } cfg_t;
  localparam cfg_t Cfg = '{XLEN: 64, RVH: 1'b0};
endpackage
module dut import cfg_pkg::*; #(parameter cfg_t Cfg2 = cfg_pkg::Cfg) (
    input logic clk_i, input logic [7:0] d_i, output logic [7:0] q);
  always_ff @(posedge clk_i) if (Cfg2.RVH) q <= d_i; else q <= ~d_i;
endmodule
