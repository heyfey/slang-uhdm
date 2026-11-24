// v11u530 attack GI: a nested if inside a block that declares its own parameter-derived localparam
package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd2};
endpackage
module dut import p::*; #(parameter cfg_t pt = CFG) (input logic a, output logic o);
  if (pt.X) begin
    assign o = a;
  end else begin : e
    localparam int L = pt.Z;
    if (pt.Y) begin : yes
      assign o = a ^ L[0];
    end
  end
endmodule
