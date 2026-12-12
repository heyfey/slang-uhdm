package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd2};
endpackage
module dut import p::*; #(parameter cfg_t pt = CFG) (input logic a, output logic [5:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    if (pt.Y == 1) begin : yes
      assign o[i] = a;
    end
  end
  for (genvar j = 0; j < 3; j++) begin : h
    if (pt.Y != 2) begin : yes
      assign o[3 + j] = ~a;
    end
  end
endmodule
