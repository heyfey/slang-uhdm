// v11u530 attack GI: if as a generate-case item without begin/end
package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd2};
endpackage
module dut import p::*; #(parameter cfg_t pt = CFG) (input logic a, output logic o);
  case (pt.X)
    5'd0: if (pt.Y) begin : yes assign o = a; end else begin : no assign o = 1'b0; end
    default: assign o = 1'b1;
  endcase
endmodule
