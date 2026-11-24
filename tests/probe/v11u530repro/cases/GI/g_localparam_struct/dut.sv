// v11u530 attack GI: nested condition reading a module localparam struct
package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd2};
endpackage
module dut import p::*; #(parameter int K = 0) (input logic a, output logic o);
  localparam cfg_t lc = '{X: 5'd0, Y: 5'd1, Z: 5'(K)};
  if (lc.X) begin
    assign o = a;
  end else begin
    if (lc.Y) begin : yes
      assign o = ~a;
    end else begin : no
      assign o = 1'b0;
    end
  end
endmodule
