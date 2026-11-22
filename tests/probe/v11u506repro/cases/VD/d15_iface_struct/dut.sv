// v11u506 VD/d15_iface_struct: attack grid of pass 506 (dotted in interface).
// The grid and its README: tools/probe/v11u506repro/README.md.
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
interface ifc #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (input logic [15:0] a);
  logic [15:0] d;
  always_comb d = Cfg.XLEN'(a);
endinterface
module dut (input logic [15:0] a, output logic [15:0] o);
  ifc u (.a(a));
  assign o = u.d;
endmodule
