// r11u506 D/d06: struct-member size cast under an override
package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
module sub #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (input logic [15:0] a, output logic [15:0] o);
  always_comb o = Cfg.XLEN'(a);
endmodule
module dut (input logic [15:0] a, output logic [15:0] o1, o2);
  sub u1 (.a(a), .o(o1));
  sub #(.Cfg('{XLEN: 32'd4, VLEN: 32'd2})) u2 (.a(a), .o(o2));
endmodule
