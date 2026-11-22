// v11u506 VX/x09_dotted_in_task: attack grid of pass 506 (dotted cast in a task).
// The grid and its README: tools/probe/v11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
module dut #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (input logic [15:0] a, output logic [15:0] o);
  task automatic t(output logic [15:0] r); r = Cfg.XLEN'(a); endtask
  always_comb t(o);
endmodule
