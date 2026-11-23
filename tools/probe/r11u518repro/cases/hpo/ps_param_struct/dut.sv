// § hpSelOpHierPathRender518 residue: grid hpo case ps_param_struct (tools/probe/r11u518repro/README.md)
package cfg; typedef struct packed { int NE; logic [63:0] BIAS; } cfg_t; endpackage
module leaf import cfg::*; #(parameter cfg_t P = '{NE: 4, BIAS: 64'd7}) (output logic [10:0] e);
  assign e = P.BIAS[P.NE-1:0];
endmodule
module top(output logic [10:0] e); leaf #(.P('{NE: 11, BIAS: 64'd1023})) u(.e(e)); endmodule
