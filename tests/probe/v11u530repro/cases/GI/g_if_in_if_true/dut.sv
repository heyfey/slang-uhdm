// v11u530 attack GI: if nested in a taken true block, unnamed
package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd2};
endpackage
module dut import p::*; #(parameter cfg_t pt = CFG) (input logic a, output logic o);
  if (pt.Y) begin
    if (pt.Z) begin
      assign o = a;
    end else begin
      assign o = ~a;
    end
  end
endmodule
