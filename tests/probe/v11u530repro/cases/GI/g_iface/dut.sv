// v11u530 attack GI: nested generate-if inside an interface
package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd2};
endpackage
interface bif import p::*; #(parameter cfg_t pt = CFG) ();
  logic d;
  if (pt.X) begin
    assign d = 1'b0;
  end else begin
    if (pt.Y) begin : yes
      assign d = 1'b1;
    end
  end
endinterface
module dut(output logic o);
  bif b();
  assign o = b.d;
endmodule
