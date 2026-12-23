// v11u530 attack IM: a wide imported pattern parameter read in an always_comb inside a generate block
package kp;
  typedef struct packed { logic [95:0] P; logic [7:0] q; } app_t;
  parameter app_t A = '{P: 96'(96'h4c52_5443), q: 8'h7};
endpackage
module top #(parameter bit EN = 1) (output logic [7:0] o);
  import kp::*;
  if (EN) begin : g
    always_comb o = A.q;
  end
endmodule
