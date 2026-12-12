package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd2};
endpackage
module dut import p::*; #(parameter cfg_t pt = CFG) (input logic clk, input logic a, output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    if (pt.Z > 1) begin : yes
      always_ff @(posedge clk) o[i] <= a;
    end else begin : no
      assign o[i] = 1'b0;
    end
  end
endmodule
