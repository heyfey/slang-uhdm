// § hpSelOpHierPathRender518 residue: grid hpo case ips_param_struct_width (tools/probe/r11u518repro/README.md)
package cfg; typedef struct packed { int W; logic [63:0] V; } cfg_t; endpackage
module leaf import cfg::*; #(parameter cfg_t P = '{W: 4, V: 64'd7}) (output logic [10:0] e);
  assign e = P.V[0 +: P.W-1];
endmodule
module top(output logic [10:0] e); leaf u(.e(e)); endmodule
