// v11u530 attack GI: nested if in a NAMED outer true block
package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd2};
endpackage
module dut import p::*; #(parameter cfg_t pt = CFG) (input logic a, output logic o);
  if (pt.Y) begin : outer
    if (pt.Z) begin : inner
      assign o = a;
    end else begin : inner2
      assign o = ~a;
    end
  end
endmodule
