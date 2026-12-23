// v11u797: control of r11u301 SC/c08: the interface home with a PARAMETER-width cast
package cfg_pkg;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd8};
endpackage
interface ifc #(parameter int W = 8);
  typedef struct packed { logic [7:0] x; logic [7:0] y; } it_t;
  localparam it_t I = '{x: W'(1), y: W'(2)};
  logic [7:0] b_o;
  assign b_o = I.y;
endinterface
module dut (output logic [7:0] b_o);
  ifc u ();
  assign b_o = u.b_o;
endmodule
