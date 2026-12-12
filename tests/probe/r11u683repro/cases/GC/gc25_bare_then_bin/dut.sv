package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd0};
endpackage
module dut import p::*; #(parameter cfg_t pt = CFG) (input logic a, output logic [1:0] o, output logic [1:0] q);
  for (genvar i = 0; i < 2; i++) begin : g
    if (pt.Y) begin : yes
      assign o[i] = ~a;
    end else begin : no
      assign o[i] = 1'b0;
    end
    if (pt.Y == 1) begin : yes2
      assign q[i] = ~a;
    end else begin : no2
      assign q[i] = 1'b0;
    end
  end
endmodule
