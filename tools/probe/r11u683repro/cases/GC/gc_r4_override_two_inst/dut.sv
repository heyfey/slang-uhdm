package p;
  typedef struct packed { logic [4:0] X; logic [4:0] Y; logic [4:0] Z; } cfg_t;
  localparam cfg_t CFG = '{X: 5'd0, Y: 5'd1, Z: 5'd0};
endpackage
module sub import p::*; #(parameter cfg_t pt = CFG) (input logic a, output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    if (i == pt.Y) begin : yes
      assign o[i] = ~a;
    end else begin : no
      assign o[i] = 1'b0;
    end
  end
endmodule
module dut import p::*; (input logic a, output logic [2:0] o1, output logic [2:0] o2);
  sub u1 (.a(a), .o(o1));
  sub #(.pt('{X: 5'd1, Y: 5'd2, Z: 5'd3})) u2 (.a(a), .o(o2));
endmodule
