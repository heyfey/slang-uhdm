// v11u530 attack GI: if nested directly in a generate-for body
package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd2};
endpackage
module dut import p::*; #(parameter cfg_t pt = CFG) (input logic [1:0] a, output logic [1:0] o);
  for (genvar i = 0; i < 2; i++) begin : L
    if (pt.Y) begin : y
      assign o[i] = a[i];
    end else begin : n
      assign o[i] = 1'b0;
    end
  end
endmodule
