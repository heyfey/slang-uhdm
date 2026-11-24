// v11u530 attack GI: a nested if inside the UNTAKEN outer branch
package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd2};
endpackage
module dut import p::*; #(parameter cfg_t pt = CFG) (input logic a, output logic o);
  if (pt.Y) begin
    assign o = a;
  end else begin
    if (pt.Z) begin : yes
      assign o = ~a;
    end
  end
endmodule
