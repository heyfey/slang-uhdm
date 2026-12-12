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
module top(input logic a, output logic [5:0] o);
  ch c0(.a(a), .o(o[2:0]));
  ch c1(.a(a), .o(o[5:3]));
endmodule
