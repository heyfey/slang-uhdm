package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd2};
endpackage
module ch import p::*; #(parameter cfg_t pt = CFG) (input logic a, output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    if (pt.Y == 1) begin : yes
      assign o[i] = a;
    end else begin : no
      assign o[i] = 1'b0;
    end
  end
endmodule
module top(input logic a, output logic [8:0] o);
  for (genvar k = 0; k < 3; k++) begin : gi
    ch c(.a(a), .o(o[3*k +: 3]));
  end
endmodule
