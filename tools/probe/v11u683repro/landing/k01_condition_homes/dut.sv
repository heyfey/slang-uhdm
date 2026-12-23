package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd2};
endpackage
module dut import p::*; #(parameter cfg_t pt = CFG) (input logic a, output logic [9:0] o);
  if (pt.Y == 1) begin : top_if
    assign o[0] = a;
  end else begin : top_else
    assign o[0] = 1'b0;
  end
  case (pt.Z == 2)
    1'b1: begin : c1 assign o[1] = a; end
    default: begin : c0 assign o[1] = 1'b0; end
  endcase
  for (genvar i = 0; i < pt.Z + 0; i++) begin : gb
    assign o[2 + i] = a;
  end
  for (genvar i = 0; i < 2; i++) begin : g
    for (genvar j = 0; j < 2; j++) begin : h
      if (pt.Y == 1) begin : yes
        assign o[4 + 2*i + j] = a;
      end else begin : no
        assign o[4 + 2*i + j] = 1'b0;
      end
    end
  end
  for (genvar i = 0; i < 2; i++) begin : q
    case (pt.X == 0)
      1'b1: begin : c1 assign o[8 + i] = ~a; end
      default: begin : c0 assign o[8 + i] = 1'b1; end
    endcase
  end
endmodule
