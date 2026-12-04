// depth three
package cfgp;
  typedef struct packed { int unsigned D; } c_s;
  typedef struct packed { c_s C; } b_s;
  typedef struct packed { b_s B; } a_s;
  localparam a_s DEFCFG = '{B: '{C: '{D: 6}}};
endpackage
module leaf #(parameter cfgp::a_s P = cfgp::DEFCFG) (output logic [7:0] o);
  localparam int unsigned BW = P.B.C.D + 1;
  assign o = 8'(BW);
endmodule
module top (output logic [7:0] o);
  leaf #(.P(cfgp::DEFCFG)) u (.o);
endmodule
