// v11u530 attack GI: an else-if chain nested in an else block
package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd2};
endpackage
module dut import p::*; #(parameter cfg_t pt = CFG) (input logic a, output logic o);
  if (pt.X) begin
    assign o = a;
  end else begin
    if (pt.Z == 5'd1) begin : a1
      assign o = 1'b1;
    end else if (pt.Y) begin : a2
      assign o = ~a;
    end else begin : a3
      assign o = 1'b0;
    end
  end
endmodule
