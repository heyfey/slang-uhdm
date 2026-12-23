// § hpSelOpHierPathRender518 residue: grid hpo case ips_struct_var_width (tools/probe/r11u518repro/README.md)
package cfg; typedef struct packed { int W; } cfg_t; endpackage
module top import cfg::*; #(parameter cfg_t C = '{W: 5}) (input logic [15:0] x, output logic [15:0] y);
  typedef struct packed { logic [15:0] id; } r_t;
  r_t r;
  always_comb begin r.id = x; y = {1'b0, r.id[0 +: C.W-1]}; end
endmodule
