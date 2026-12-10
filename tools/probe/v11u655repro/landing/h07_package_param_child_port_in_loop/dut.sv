package p;
  typedef struct packed { logic [8:0] lo; logic [8:0] hi; } cfg_t;
  localparam cfg_t pt = '{lo: 9'h004, hi: 9'h007};
endpackage
module child import p::*; (input logic [pt.hi:pt.lo] d, output logic q);
  assign q = d[4];
endmodule
module top(output logic [2:0] o);
  import p::*;
  for (genvar i = 0; i < 3; i++) begin : g
    logic [pt.hi:pt.lo] v;
    child c (.d(v), .q(o[i]));
  end
endmodule
