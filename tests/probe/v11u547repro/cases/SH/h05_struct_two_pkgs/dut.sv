// ownParamPhantomElabPa547: v11u547 attack SH/h05_struct_two_pkgs
package cfg_pkg;
  typedef struct packed { int unsigned XLEN; bit RVH; } cfg_t;
  localparam cfg_t Cfg = '{XLEN: 64, RVH: 1'b0};
endpackage
package cfg2_pkg;
  localparam cfg_pkg::cfg_t Cfg = '{XLEN: 32, RVH: 1'b1};
endpackage
module dut import cfg_pkg::*, cfg2_pkg::*; #(parameter cfg_t Cfg = cfg_pkg::Cfg) (
    input logic clk_i, input logic [7:0] d_i, output logic [7:0] q);
  always_ff @(posedge clk_i) if (Cfg.RVH) q <= d_i; else q <= ~d_i;
endmodule
